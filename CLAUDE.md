# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

@AGENTS.md

## What this is

A static Astro site (GitHub Pages, org root `wecouldhavebuiltthat.github.io`) listing failed government software projects. The core rule: **every fact on the site traces to a source listed on that entry, and a person approves every entry before it is published.** No accounts, analytics, comments or newsletter. Do not add them.

## Commands

| Command | What it does |
| --- | --- |
| `npm run dev` / `astro dev --background` | Dev server at `localhost:4321` (drafts are visible in dev only) |
| `npm run build` | Production build to `dist/`; also validates every entry's schema |
| `tests/schema.sh` | The test suite: builds each fixture in `tests/fixtures/<case>/` and checks the good one builds and each bad one fails with its expected message |
| `WCBT_PROJECTS_DIR=./tests/fixtures/<case> npx astro build --outDir <tmp>` | Run one fixture case by hand |
| `scripts/daily.sh --dry-run` | Dry-run the daily maintenance job (links, CDT candidates, build; never pulls or pushes) |

There is no linter or unit test runner. `npm run build` plus `tests/schema.sh` passing is the bar for any change.

## Architecture

- **Content lives entirely in frontmatter.** `src/content/projects/<slug>.md` entries have an empty Markdown body; a published entry with body text fails the build (`getPublished` in `src/lib/projects.ts`). Files starting with `_` are ignored. `placeholder.md` is a fake draft for layout testing.
- **The schema is the fact-checker.** `src/content.config.ts` defines each fact as `{ value, sources: [ids] }` and each claim as `{ text, sources }`. A `superRefine` runs only for `draft: false` entries and fails the build on unsourced facts, unknown source ids, duplicate source ids, an empty `cost_note`, or empty `what_broke` / `human_impact` / `buyer_mistakes`. `rebuild_scope` is our proposal and needs no sources. Dates are `YYYY`, `YYYY-MM` or `YYYY-MM-DD`: never add a month or day the source doesn't give.
- **`src/content.config.ts` and `src/lib/projects.ts` are marked FROZEN** ("only the lead agent may change this file"). Don't edit them unless the user explicitly asks for a schema change; if you do, add or update a fixture in `tests/fixtures/` and a case in `tests/schema.sh`.
- **Drafts vs published.** `getPublished()` (published only, sorted by cost desc) is for anything that counts or totals entries. `getVisible()` adds drafts in `astro dev` only; production never builds drafts.
- **Citations render through `src/components/Cites.astro`**, which numbers source ids by their position in the entry's `sources` list. `sourceById` throws on an unknown id so a bad id can't render silently.
- **Costs.** `cost.estimate: true` when the source calls the figure an estimate; pages must then show the "Estimated" label (see `index.astro`, `projects/[id].astro`). `formatCost` in `src/lib/format.ts` never rounds away precision. Never sum overlapping cost figures.
- **Internal links** go through `url()` in `src/lib/format.ts` (prefixes `BASE_URL`).
- **Issue links** (rebuild, submit, correction) are pre-filled GitHub issue URLs built in `src/lib/issues.ts` from `REPO` in `src/site.config.ts`.

## Adding or editing an entry

Follow the README's "Add an entry" steps. Rules that matter most:

- Never invent or estimate a cost, date, quote or source. Every claim must be backed by text you actually loaded from the cited source.
- New entries start as `draft: true`. Only the owner flips `draft` to `false`.
- `cost_note` says what the cost covers and as of when.
- Record the evidence in `docs/claims.md`: one section per entry with a sources table (URL, whether it loaded, how it was fetched) and a claims table mapping each field to the exact source quote, plus a "Left out" list of what was deliberately not used and why. Sources that could not be read are listed as not cited, and nothing from them goes in the entry.
- People named in sources (officials, union leaders, reviewers) are often described by role rather than named; check the existing entries and `docs/claims.md` before naming someone.

## Deploy and daily job

- Pushing to `main` deploys via `.github/workflows/deploy.yml` (`withastro/action`). Its header comment saying there is no remote is stale: `origin` exists.
- `scripts/daily.sh` runs from a systemd user timer (`systemd/`) on the owner's machine: checks source links, appends CDT outcome candidates to `.daily/candidates.json` (git-ignored leads, never published), builds, and pushes already-committed work. It never edits tracked files or commits. Details in `docs/daily-job.md`. Don't install, start or enable the timer without the owner's approval.
