#!/usr/bin/env bash
# Proves the build rejects bad published entries and accepts a good one.
# Usage: tests/schema.sh   (run from the repo root)
set -uo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
fail=0

build() { WCBT_PROJECTS_DIR="./tests/fixtures/$1" npx astro build --outDir "$out/$1" >"$out/$1.log" 2>&1; }

if build good; then echo "PASS good: builds"; else echo "FAIL good: did not build"; tail -20 "$out/good.log"; fail=1; fi

for case in missing-source unknown-id no-human-impact no-cost-note body-text; do
  if build "$case"; then
    echo "FAIL $case: built, but should have failed"; fail=1
  else
    echo "PASS $case: build failed: $(grep -m1 -iE 'unsourced|unknown source|need at least|cost_note must|empty Markdown body' "$out/$case.log" | sed 's/^[[:space:]]*//')"
  fi
done
exit $fail
