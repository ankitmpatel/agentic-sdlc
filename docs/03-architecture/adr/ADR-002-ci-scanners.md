---
adr_id: ADR-002
title: Gitleaks, OSV-Scanner and Semgrep CE in the CI template
status: Accepted
date: 2026-12-25
deciders: Project owner
related: [REQ-016, Q-006]
---

# ADR-002 — Gitleaks, OSV-Scanner and Semgrep CE in the CI template

## Context
The optional workflow needs secret, dependency and static scans that work for any stack, in private repositories, without a paid plan.

## Options considered
| Option | Pros | Cons |
|---|---|---|
| A. Gitleaks, OSV-Scanner and Semgrep CE, run as command-line tools | Free, many languages, not tied to GitHub | Three tools to keep up to date |
| B. GitHub's own secret scanning, dependency review and CodeQL | Well integrated | Private repositories generally need a paid security plan |
| C. `npm audit` and linters only | Very simple | Node only; no secret scan |

## Decision
Option A. Versions are pinned, and licenses and flags are checked against each tool's documentation during the build. Semgrep runs with metrics off.

## Consequences
Dependency names are sent to the OSV service, and Semgrep downloads its rules. Source code stays on the CI runner. Findings fail the job; exceptions are recorded in each tool's ignore file with a reason.
