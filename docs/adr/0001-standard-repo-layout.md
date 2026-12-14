---
status: accepted
date: 2026-12-14
---
# Standard repo layout and decision records

## Context and problem statement
This repo grew under the old agent setup (a lead session, generated NOW.md/STATE files, hooks). That process is gone.
Every repo should look the same so any agent or person can pick it up cold.

## Considered options
- The golden-path layout from `Michael-A-Fry/project-template` (homelab ADR 0140), trimmed to what this repo needs
- Keep the old per-repo process files

## Decision outcome
Chosen: the golden path. AGENTS.md (<=30 lines; CLAUDE.md imports it), a short README, `just check` (pre-commit file
hygiene + gitleaks secret scan) run by CI on the homelab runners, Dependabot, SECURITY.md, and ADRs here. The old
process files were removed in one archive commit (git history keeps them).

### Consequences
- Good: one shape across repos; no generated files to keep alive; secrets are scanned on every commit and in CI.
- Bad: the old session-notes ritual is gone; open work lives in TODO.md (or Todoist) only.
