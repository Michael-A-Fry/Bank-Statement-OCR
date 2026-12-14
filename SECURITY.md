# Security

Public project, one owner (Michael Fry). Report a vulnerability privately (GitHub "Report a vulnerability" on this
repo), not in a public issue. Real bank statements and account data never go in this repo: only synthetic samples;
`samples/_private_staging/` and every runtime folder are git-ignored. Secrets never go in either (the admin password
lives in a local, git-ignored config). Every commit and CI run is scanned by gitleaks (pre-commit), GitHub secret
scanning is on, and Dependabot bumps the pinned actions and hooks with a 7-day cooldown.
