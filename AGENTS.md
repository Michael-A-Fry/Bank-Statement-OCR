# Bank-Statement-OCR (Statement Studio): pure-R engine turning bank and card statements into proven Excel, CSV and JSON
PUBLIC repo. Start with README.md, then docs/design.md (technical map) and docs/context/charter.md (must / never).

## Map
- app.R (Shiny app), run.R (CLI), R/ (engine), recipes/ (one per bank design), dictionaries/, config/ (example only).
- tests/testthat (+ fixtures, expected outputs); docs/ (overview, design, story, for-analysts, operational, context).
- CHANGELOG.md: history and measured figures. docs/adr/: decisions with their why.

## Run
- `just run` (app) or `Rscript run.R <file> [bank] [outdir]`. Deploying: docs/operational/deploy-on-the-qlik-server.md.

## Check
- `just check` = pre-commit (hygiene + gitleaks) + `Rscript tests/run_tests.R` (fails on any failure, error or skip).
  CI runs the same on GitHub-hosted runners (public repo). Needs R + tesseract + poppler (see justfile header).

## Rules
- Public: synthetic statements only, never real account data (samples/_private_staging/ is git-ignored).
- No Python and no machine learning in the engine. Never a silently wrong figure: unproven readings go to a person.
- Docs are tested (links, indexes, figures): a moved or renamed page must be relinked or the suite fails.
- Commit with explicit paths (no `git add -A`/`.`), no force-push, no AI co-author trailers; author Michael Fry.
