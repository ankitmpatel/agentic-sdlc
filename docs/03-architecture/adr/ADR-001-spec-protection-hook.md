---
adr_id: ADR-001
title: Protect approved specs with a dependency-free Bash hook
status: Accepted
date: 2026-12-25
deciders: Project owner
related: [REQ-015]
---

# ADR-001 — Protect approved specs with a dependency-free Bash hook

## Context
Approved specs are frozen, but only by instruction. A deny rule matches a path, not a file's status, so it can't tell a draft from an approved document.

## Options considered
| Option | Pros | Cons |
|---|---|---|
| A. Bash hook that reads the call with `sed` | No dependencies; same Bash 3.2 as the installer | Must parse a little JSON by hand |
| B. Bash hook with `jq` | Clean parsing | `jq` may be missing, and the hook would then silently do nothing |
| C. Python or Node hook | Clean parsing | Adds a runtime that some projects don't have |

## Decision
Option A. It reads only `file_path`, `old_string` and `new_string`, and each path is covered by a test.

## Consequences
Covers `Edit` and `Write`, not shell commands. If it can't read a call, it allows it.
