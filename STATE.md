# STATE: Bank-Statement-OCR / Statement Studio (18 Dec 2026)
- What: a pure-R engine and Shiny app that turns bank and card statements (CSV, Excel, PDF, scans) into Excel, CSV and JSON, each reading proven by the statement's own arithmetic. PUBLIC repo. 373 files, 150 R.
- Version 3.0.0, marked live. Last activity: main 15 Dec 2026 (PR #3, rules block). 1 open PR (#1), 0 issues, 12 branches.
- Works: CI on main passed 14 Dec (`just check`: hygiene, gitleaks, full R suite). README figures on the synthetic dev set: 121 of 128 text PDFs, 12 of 15 scans read right; 0 read wrongly.
- Not run here (needs R, tesseract, poppler).
- FLAG: Michael to check. `Statement Converter 300925.qvf` sits in the root of a public repo. A Qlik app file can carry loaded data. Not opened.
- Not done: the held-back acceptance sets have not been scored (README).
## Next 3
1. Check the .qvf holds no data; if unsure, remove it from the repo and its history.
2. Score the held-back acceptance sets and record the figures in CHANGELOG.md.
3. Merge or close PR #1 (from 1 Dec) and prune the 3 `wip/*` and 5 `claude/*` branches.
