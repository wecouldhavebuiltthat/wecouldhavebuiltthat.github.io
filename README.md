# We Could've Built That

A static site (Astro, deployed to GitHub Pages) that lists failed government software projects: what each one cost, what broke, who it hurt, and what the buyer got wrong. Every fact on the site traces to a source listed on that entry. There are no accounts, comments, analytics or newsletter. A person approves every entry before it is published.

## Local development

Run from the repo root.

| Command | What it does |
| --- | --- |
| `npm install` | Install dependencies |
| `npm run dev` | Dev server at `localhost:4321` |
| `npm run build` | Build to `./dist/` (also validates every entry's schema) |
| `npm run preview` | Preview the build locally |
| `tests/schema.sh` | Check that the build rejects bad entries and accepts a good one |

## Add an entry

1. Copy the shape of `tests/fixtures/good/good.md` to `src/content/projects/<slug>.md`.
2. Fill in the frontmatter. Every fact needs `sources:` ids that exist in the entry's own `sources` list. Do not invent or estimate a cost, date, quote or source.
3. `cost_note` says what the cost covers and as of when. Do not add overlapping cost figures together.
4. Set `draft: true` until a person approves the entry. Only the owner flips it to `false`.
5. Keep the Markdown body empty. All content lives in the frontmatter.
6. Run `npm run build` and `tests/schema.sh`. Both must pass.

Files in `src/content/projects/` whose names start with `_` are ignored.

## Daily job

A script (`scripts/daily.sh`) checks source links, collects new candidates from California's statewide IT project outcomes list, builds the site and pushes commits the owner already approved. It is run by a systemd user timer on the owner's machine. See [docs/daily-job.md](docs/daily-job.md) for what each step does, how to dry-run it and how to check on it.

To turn the timer off:

```sh
systemctl --user disable --now wcbt-daily.timer
```
