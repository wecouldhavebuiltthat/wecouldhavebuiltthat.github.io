#!/usr/bin/env bash
# Proves the build rejects bad published entries and accepts a good one.
# Each bad case must fail AND say why: its log has to contain the expected message.
# Usage: tests/schema.sh   (run from the repo root)
set -uo pipefail
cd "$(dirname "$0")/.."
# Output lives inside the repo so Astro can rename assets from .astro/ (no EXDEV across filesystems).
out=$(mktemp -d "$PWD/.schema-test.XXXXXX")
trap 'rm -rf "$out"' EXIT
fail=0

build() { WCBT_PROJECTS_DIR="./tests/fixtures/$1" npx astro build --outDir "$out/$1" >"$out/$1.log" 2>&1; }

if build good; then echo "PASS good: builds"; else echo "FAIL good: did not build"; tail -15 "$out/good.log"; fail=1; fi

expect() {
  case "$1" in
    missing-source) echo "Unsourced fact" ;;
    unknown-id) echo "Unknown source id" ;;
    no-human-impact) echo "need at least one human_impact" ;;
    no-cost-note) echo "cost_note must say what the cost covers" ;;
    body-text) echo "must have an empty Markdown body" ;;
  esac
}

for case in missing-source unknown-id no-human-impact no-cost-note body-text; do
  want=$(expect "$case")
  if build "$case"; then
    echo "FAIL $case: built, but should have failed"; tail -15 "$out/$case.log"; fail=1
  elif grep -qF "$want" "$out/$case.log"; then
    echo "PASS $case: build failed: $(grep -m1 -F "$want" "$out/$case.log" | sed 's/^[[:space:]]*//')"
  else
    echo "FAIL $case: build failed, but not with expected message \"$want\""; tail -15 "$out/$case.log"; fail=1
  fi
done
exit $fail
