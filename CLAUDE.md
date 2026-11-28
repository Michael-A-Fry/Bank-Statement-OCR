# Bank-Statement-OCR: pure-R engine that turns bank and card statements into proven, structured Excel, CSV and JSON
folder: ~/code/Bank-Statement-OCR
register: TODO.md

## At the start of every session, before anything else
1. `git log --oneline -8` (what changed lately).
2. The open items in the register named above (unticked `- [ ]` rows, or table rows whose status is open/to do/waiting).
3. NOW.md: the dated session notes. A note older than 14 days may be out of date: check it against its source
   (the commit, the register row, the mail) before you trust it or act on it.
Then answer or start work. Don't read the rest of the repo until the task needs it.

## What this is
- Statement Studio: each bank design is a recipe; every reading is proven by the statement's own arithmetic (running balance, opening plus movements equals closing).
- Entry points: `app.R` (the app), `run.R` (CLI). Recipes in `recipes/`, status in `RECIPES-STATUS.md`, history in `CHANGELOG.md`.

## How to run and check
- Run: `Rscript run.R <file> [bank] [outdir]`; the app starts from `app.R`.
- Gate: `Rscript tests/run_tests.R` exits 0 (testthat over `tests/testthat`).

## Rules for this repo
- Public repo: synthetic statements only, never real account data. No Python and no machine learning in the engine.
- Never a silently wrong figure: an unproven reading is shown to a person, not guessed.

## Before you stop
Add one dated line to NOW.md for each change that matters (`- YYYY-MM-DD what changed (source: ...)`), newest
first. Keep it to 40 lines; move older lines to LOG.md. Commit NOW.md with the work.
