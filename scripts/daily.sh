#!/usr/bin/env bash
# Daily maintenance job for "We Could've Built That". See docs/daily-job.md.
# Steps: 1 tree/remote, 2 source links, 3 CDT outcomes, 4 build, 5 push approved commits.
# The job never edits tracked files and never commits. It never publishes candidates.
# Options: --dry-run (steps 2-4 for real; never pull or push), --projects-dir DIR.
set -euo pipefail

DRY_RUN=0
PROJECTS_DIR="${WCBT_PROJECTS_DIR:-}"
while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) DRY_RUN=1 ;;
    --projects-dir) shift; PROJECTS_DIR="${1:?--projects-dir needs a directory}" ;;
    -h|--help) sed -n '2,6p' "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/.."
ROOT="$PWD"
TODAY="$(date +%F)"
mkdir -p .daily/logs
LOG=".daily/logs/$TODAY.log"
REPORT=".daily/links-$TODAY.txt"
CANDIDATES=".daily/candidates.json"
CDT_URL="https://www.cdt.ca.gov/statewide-it-project-outcomes/"
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36"
[ -n "$PROJECTS_DIR" ] || PROJECTS_DIR="$ROOT/src/content/projects"
export WCBT_PROJECTS_DIR="$PROJECTS_DIR"

exec > >(tee -a "$LOG") 2>&1
log() { printf '%s %s\n' "$(date '+%F %T')" "$*"; }

urls_file="$(mktemp)"
cdt_html="$(mktemp)"
on_exit() {
  local rc=$?
  rm -f "$urls_file" "$cdt_html"
  [ "$rc" -eq 0 ] || log "FAILED (exit $rc): nothing was pushed; the last published site stays live"
}
trap on_exit EXIT

mode="real run"; [ "$DRY_RUN" -eq 1 ] && mode="dry run"
log "start ($mode) in $ROOT"

# Find node and npm even under a minimal systemd PATH (mise shims, then mise itself).
export PATH="$HOME/.local/share/mise/shims:$HOME/.local/bin:/usr/local/bin:$PATH"
if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  if command -v mise >/dev/null 2>&1; then
    node_bin="$(mise which node 2>/dev/null || true)"
    [ -z "$node_bin" ] || PATH="$(dirname "$node_bin"):$PATH"
  fi
fi
if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  log "ERROR: node/npm not found (looked in PATH, ~/.local/share/mise/shims, and 'mise which node'). Install node with mise."
  exit 1
fi
log "node $(node --version) at $(command -v node)"

# ---- Step 1: working tree and remote ----
log "step 1: working tree and remote"
HAS_REMOTE=0
if git remote get-url origin >/dev/null 2>&1; then HAS_REMOTE=1; fi
if [ -n "$(git status --porcelain)" ]; then
  if [ "$DRY_RUN" -eq 1 ]; then
    log "dirty: a real run would stop here"
  else
    log "ERROR: working tree has uncommitted changes; stopping (nothing pulled, built or pushed)"
    git status --short
    exit 1
  fi
fi
if [ "$HAS_REMOTE" -eq 0 ]; then
  log "no remote: skipped pull/push"
elif [ "$DRY_RUN" -eq 1 ]; then
  log "dry run: would run 'git pull --ff-only'"
else
  git pull --ff-only || { log "ERROR: git pull --ff-only failed; stopping"; exit 1; }
fi

# ---- Step 2: source links ----
log "step 2: source links in $PROJECTS_DIR"
python3 -I - "$PROJECTS_DIR" >"$urls_file" <<'PY'
import sys, re, pathlib
seen = set()
for f in sorted(pathlib.Path(sys.argv[1]).glob("*.md")):
    if f.name.startswith("_"):
        continue
    text = f.read_text(encoding="utf-8")
    m = re.match(r"---\n(.*?)\n---", text, re.S)
    if not m:
        continue
    fm = m.group(1)
    i = re.search(r"^sources:", fm, re.M)
    if not i:
        continue
    for u in re.findall(r"""\burl:\s*["']?(https?://[^"'\s,}]+)""", fm[i.end():]):
        if u not in seen:
            seen.add(u)
            print(u)
PY
n_urls=$(wc -l <"$urls_file")
printf 'Link report %s (%s URLs)\n' "$TODAY" "$n_urls" >"$REPORT"
n_ok=0; n_dead=0; n_blocked=0
probe() { # prints the final HTTP status (000 on DNS/timeout/connection failure)
  curl -sS -L -o /dev/null -m 20 --connect-timeout 10 -A "$UA" "$@" -w '%{http_code}' 2>/dev/null || true
}
while IFS= read -r url; do
  [ -n "$url" ] || continue
  code="$(probe -I "$url")"; code="${code:-000}"
  case "$code" in
    2??|3??) ;;
    *) code="$(probe "$url")"; code="${code:-000}" ;;
  esac
  case "$code" in
    403|429) label=BLOCKED; n_blocked=$((n_blocked+1)) ;;
    2??|3??) label=OK; n_ok=$((n_ok+1)) ;;
    *) label=DEAD; n_dead=$((n_dead+1)) ;;
  esac
  log "link $label $code $url"
  printf '%s %s %s\n' "$label" "$code" "$url" >>"$REPORT"
done <"$urls_file"
log "links: $n_urls checked, $n_ok ok, $n_blocked blocked (403/429, not necessarily dead), $n_dead dead. Report: $REPORT"
printf 'Summary: %s ok, %s blocked, %s dead\n' "$n_ok" "$n_blocked" "$n_dead" >>"$REPORT"

# ---- Step 3: CDT statewide IT project outcomes ----
log "step 3: CDT outcomes from $CDT_URL"
if curl -sS -L -f -m 60 --connect-timeout 15 -A "$UA" -o "$cdt_html" "$CDT_URL"; then
  cdt_out="$(python3 -I - "$cdt_html" "$CANDIDATES" "$CDT_URL" "$TODAY" 2>&1 <<'PY'
import sys, json, os
from html.parser import HTMLParser

html_path, cand_path, url, today = sys.argv[1:5]

class T(HTMLParser):
    def __init__(self):
        super().__init__(); self.rows = []; self.row = None; self.cell = None; self.in_table = False
    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag == "table" and "tablepress" in (a.get("class") or ""): self.in_table = True
        elif self.in_table and tag == "tr": self.row = []
        elif self.in_table and tag in ("td", "th") and self.row is not None: self.cell = []
    def handle_data(self, d):
        if self.cell is not None: self.cell.append(d)
    def handle_endtag(self, tag):
        if tag in ("td", "th") and self.cell is not None:
            self.row.append(" ".join("".join(self.cell).split())); self.cell = None
        elif tag == "tr" and self.row is not None:
            if self.row: self.rows.append(self.row)
            self.row = None
        elif tag == "table": self.in_table = False

p = T(); p.feed(open(html_path, encoding="utf-8", errors="replace").read())
rows = [r for r in p.rows if len(r) >= 6]
if not rows or rows[0][5].lower() != "outcome":
    sys.exit("table with Agency/Department/Project/Cost/Date/Outcome columns not found")
data = rows[1:]
flagged = [r for r in data if r[5] in ("Failed", "Challenged")]
existing = json.load(open(cand_path)) if os.path.exists(cand_path) else []
seen = {(c["name"], c["department"]) for c in existing}
new = []
for agency, dept, name, cost, date, outcome in flagged:
    if (name, dept) in seen:
        continue
    c = {"name": name, "agency": agency, "department": dept, "outcome": outcome,
         "source_url": url, "first_seen": today}
    if cost.isdigit(): c["cost_usd_as_listed_by_cdt"] = int(cost)
    elif cost: c["cost_as_listed_by_cdt"] = cost
    if date: c["implementation_date_as_listed_by_cdt"] = date
    new.append(c)
tmp = cand_path + ".tmp"
with open(tmp, "w") as fh:
    json.dump(existing + new, fh, indent=2); fh.write("\n")
os.replace(tmp, cand_path)
nf = sum(r[5] == "Failed" for r in flagged)
print(f"CDT: {len(data)} projects listed, {len(flagged)} Failed/Challenged "
      f"({nf} Failed, {len(flagged) - nf} Challenged), {len(new)} new; "
      f"{len(existing) + len(new)} candidates on file in {cand_path}")
PY
)" && log "$cdt_out" || log "WARNING: could not parse the CDT page ($cdt_out); continuing"
else
  log "WARNING: could not fetch the CDT page; continuing"
fi
log "candidates are never committed or published; the owner approves every entry by hand"

# ---- Step 4: build ----
log "step 4: npm run build"
if npm run build 2>&1; then
  log "build: passed"
else
  log "ERROR: build failed; stopping before any push"
  exit 1
fi

# ---- Step 5: publish ----
log "step 5: publish"
if [ "$HAS_REMOTE" -eq 0 ]; then
  log "no remote: skipped pull/push"
else
  ahead=$(git rev-list --count origin/main..main 2>/dev/null || echo 0)
  if [ "$ahead" -eq 0 ]; then
    log "nothing pushed: local main has no commits that are not on origin/main"
  elif [ "$DRY_RUN" -eq 1 ]; then
    log "dry run: would push $ahead commit(s) with 'git push origin main'"
  else
    git push origin main
    log "pushed $ahead commit(s) to origin/main"
  fi
fi
log "done"
