# Daily job

`scripts/daily.sh` is a maintenance script. It uses no LLM and no paid API: only bash, curl, python3 (standard library), git and npm. It never edits tracked files and never makes commits. It never publishes a candidate.

## What each step does

1. **Working tree and remote.** If `git status --porcelain` shows changes, the run stops with a non-zero exit. If the repo has no `origin` remote it logs `no remote: skipped pull/push` and continues. With a remote it runs `git pull --ff-only` and stops if that fails.
2. **Source links.** It collects every `url:` under `sources:` in `src/content/projects/*.md` (files starting with `_` are skipped) and checks each with curl (20 second timeout, follows redirects, a generic browser User-Agent, HEAD first and GET if HEAD does not succeed). Every URL is logged with its status. 4xx (except 403 and 429), 5xx, DNS failures and timeouts are logged as `DEAD`. 403 and 429 are logged as `BLOCKED` (bot blocking, not necessarily dead). Dead links do not stop the run. The report goes to `.daily/links-<YYYY-MM-DD>.txt`.
3. **CDT outcomes.** It fetches <https://www.cdt.ca.gov/statewide-it-project-outcomes/>. The page is a static HTML table (TablePress, "Completed IT Project List") with the columns Agency Name, Department Name, Project Name, Cost, Implementation Date and Outcome. Rows marked `Failed` or `Challenged` that are not already in `.daily/candidates.json` (matched on project name plus department) are appended with name, agency, department, outcome, the cost and date exactly as the page lists them, the source URL and the first-seen date. The page does not say what the Cost column covers, so treat it as unverified until you read the CDT source. If the page cannot be fetched or parsed, the job logs a warning and continues.
4. **Build.** `npm run build`. Any error stops the run with a non-zero exit.
5. **Publish.** If a remote exists, the build passed and local `main` has commits that are not on `origin/main` (commits you made, that is, approved content), it runs `git push origin main`. Otherwise it logs why nothing was pushed. It never force-pushes. GitHub Pages only redeploys on a push, so any failure before this step leaves the last good site live.

## Where things go

All of this is under `.daily/`, which is git-ignored. Nothing in it is committed or published.

| What | Where |
| --- | --- |
| Log (timestamped, also printed to stdout) | `.daily/logs/<YYYY-MM-DD>.log` |
| Link report | `.daily/links-<YYYY-MM-DD>.txt` |
| New project candidates | `.daily/candidates.json` |

Candidates are leads only. You approve every entry by hand: read the sources, write the entry (see the README), and commit it yourself.

## Dry run

```sh
scripts/daily.sh --dry-run
```

This runs steps 2 to 4 for real and never pulls, commits or pushes. It logs what a real run would do. A dirty tree logs `dirty: a real run would stop here` and the run continues, so you can test with uncommitted work. To check links against other files, use `--projects-dir DIR` (or set `WCBT_PROJECTS_DIR`).

The script can be run from any directory. It finds node through the mise shims (`~/.local/share/mise/shims`), then `mise which node`, and stops with a clear message if node is not found.

## Install and enable the timer (only with the owner's approval)

The unit files are in `systemd/`. They are not installed by default. Run these on the Omarchy machine only with the owner's approval:

```sh
mkdir -p ~/.config/systemd/user
ln -s ~/github/we-couldve-built-that/systemd/wcbt-daily.service ~/.config/systemd/user/
ln -s ~/github/we-couldve-built-that/systemd/wcbt-daily.timer ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now wcbt-daily.timer
```

The timer uses `OnCalendar=daily` with `Persistent=true`, so a run missed while the laptop was asleep or off happens when it next wakes. `RandomizedDelaySec=30min` spreads the start time.

## Check that it ran

```sh
systemctl --user list-timers wcbt-daily.timer
systemctl --user status wcbt-daily.service
journalctl --user -u wcbt-daily
tail .daily/logs/$(date +%F).log
```

To run it once now through systemd: `systemctl --user start wcbt-daily.service` (only with the owner's approval, since it is a real run and will push approved commits).

## Turn it off

```sh
systemctl --user disable --now wcbt-daily.timer
```

To remove it completely, also run `rm ~/.config/systemd/user/wcbt-daily.{service,timer}` and `systemctl --user daemon-reload`.
