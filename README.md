# Statement Studio: bank statement conversion engine

A pure-**R** engine that turns a bank or card statement (CSV, TSV, Excel, PDF, scanned PDF) into clean, structured
data (**Excel + CSV + JSON**) for forensic accounting: descriptions kept verbatim, nothing hidden is ever read, no
silent data loss, and **no silently wrong figures**. Every bank design is a **recipe**, and every reading is
**proven** by the statement's own arithmetic (running balance; opening plus movements equals closing). A reading it
cannot prove is shown to a person with the reason. No Python, no machine learning.

## Run

- App: `just run` (or double-click `RUN-ME.bat` on Windows). CLI: `Rscript run.R <file> [bank] [outdir]`.
- Check: `just check` (file hygiene + gitleaks secret scan, then `Rscript tests/run_tests.R`, which fails on any
  failure, error or skip). Needs R 4.x, tesseract and poppler; the justfile header lists the packages.
- New here: [first-time-setup.md](docs/operational/first-time-setup.md). For the team server:
  [deploy-on-the-qlik-server.md](docs/operational/deploy-on-the-qlik-server.md), then
  [go-live-checklist.md](docs/operational/go-live-checklist.md) and [rolling-back.md](docs/operational/rolling-back.md).
  From 2.x: [updating-2.x-to-3.0.md](docs/operational/updating-2.x-to-3.0.md); from 1.x first
  [release-2.0.0-hand-carry.md](docs/operational/release-2.0.0-hand-carry.md).

## Docs

- [overview.md](docs/overview.md): what it is, what it does and guarantees, what it does not, who does what, cost.
- [design.md](docs/design.md): the technical map for a developer inheriting it cold.
- [story.md](docs/story.md): how it got this shape, and why.
- [For analysts](docs/for-analysts/README.md), [Operational](docs/operational/README.md) (setup, running, backup,
  updating, admin, Qlik) and [Context](docs/context/README.md) (charter, specs, registers, roadmap).
- Inheriting it: [charter.md](docs/context/charter.md), then design.md, then
  [maintaining-the-engine.md](docs/operational/maintaining-the-engine.md) and
  [backup-and-restore.md](docs/operational/backup-and-restore.md). A conversion looks wrong:
  [investigating-a-wrong-conversion.md](docs/operational/investigating-a-wrong-conversion.md).
- History: [CHANGELOG.md](CHANGELOG.md). Decisions: `docs/adr/`.

## Status

Version 3.0.0 (`VERSION`), live. Measured on the realistic synthetic dev set (the 2.0.0 entry in
[CHANGELOG.md](CHANGELOG.md)): 121 of 128 text PDFs, 5 of 5 Excel files, 4 of 7 CSV files and 12 of 15 scans read
automatically and correctly; **none read automatically and wrongly, on any set**. The held-back acceptance sets have
not been scored yet. The last full run of the suite is recorded in
[maintaining-the-engine.md](docs/operational/maintaining-the-engine.md).

Public repo: synthetic statements only, never real account data.
