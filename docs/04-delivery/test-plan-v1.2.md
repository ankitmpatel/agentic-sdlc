---
doc_id: TEST-PLAN
title: Test Plan — agentic-sdlc framework v2
version: 1.2
status: Approved
owner: Project owner
created: 2026-11-13
updated: 2026-12-25
approved_by: Project owner
approved_on: 2026-12-25
supersedes: test-plan-v1.1.md
prd: PRD-v1.2
design: docs/03-architecture/tech-design-v1.0.md
sources: [PRD-v1.2, SRC-009, SRC-010]
---

# Test Plan — agentic-sdlc framework v2

## Revision history
| Version | Date | Author | Change | Reason |
|---|---|---|---|---|
| 1.0 | 2026-11-13 | main session (Claude) | Initial draft | SRC-003, REQ-008 |
| 1.0 | 2026-11-13 | Project owner | Approved | SRC-004 |
| 1.1 | 2026-11-13 | main session (Claude) | Scope extended to REQ-009; git/GitHub excluded (DEC-004) | SRC-007 |
| 1.1 | 2026-11-13 | Project owner | Approved with REQ-009 test cases ("Approve and build now") | SRC-007 |
| 1.2 | 2026-12-25 | main session (Claude) | Scope extended to REQ-010 … REQ-016: hook tests, workflow checks and manual agent scenarios | SRC-009 |
| 1.2 | 2026-12-25 | Project owner | Approved with the test cases for REQ-010 … REQ-016 (Gate B) | SRC-010 |

## 1. Scope
**In scope:** REQ-001 … REQ-016 (PRD-v1.2): what the installer produces, and the rule text in the installed files.
**Out of scope:** git and GitHub in the target project (the installer must not touch them, DEC-004; TC-009.13 checks this); repeated or scored evals of how agents behave at runtime (whether an agent actually asks, versions documents, or records runs). This is checked by the reviewer on each PR using `review-pr`, and by the four manual scenarios TC-010.9, TC-010.16, TC-013.10 and TC-014.4, not by this suite.

## 2. Test levels and tools
| Level | What it covers | Tool / command | Owner |
|---|---|---|---|
| Scenario (integration) | Installer runs in temporary folders: new, existing, re-run, legacy upgrade, stack choice, install record, invalid input | `bash tests/setup.test.sh` | developer |
| Hook (unit) | `protect-specs.sh` given sample tool calls on stdin: exit code and message | `bash tests/setup.test.sh` | developer |
| Static | Script syntax | `for f in agent-setup.sh tests/setup.test.sh templates/framework/claude/hooks/*.sh; do bash -n "$f"; done` | developer |
| Manual | Rule content that a grep can't meaningfully verify (TC-003.4, TC-003.5, TC-004.3), the four agent scenarios, deny rules in a live session (TC-015.2) and the workflows on GitHub (TC-016.1, TC-016.2, TC-016.5) | Steps in the test-case files | reviewer |

## 3. Environments and test data
macOS with Bash 3.2 (the oldest supported shell) and Python 3 for JSON/YAML checks. PyYAML is optional: TC-002.3 is skipped without it. All test data is created in `mktemp -d` folders and deleted afterwards.

## 4. Entry criteria
- `bash -n` passes for both scripts.

## 5. Exit criteria
- Every acceptance criterion has a positive and a failure test case, or a recorded N/A reason
- 0 failed checks; any skip has a stated reason
- Manual cases executed and recorded in the RUN
- No open Blocker or Major defect

## 6. Regression suite
The whole of `tests/setup.test.sh` (under 10 s) runs on every PR and before every release.

## 7. Risks
| Risk | Impact | Mitigation |
|---|---|---|
| Static greps prove the rule text exists, not that agents follow it | Medium | Reviewer checklist on every PR; future: an eval suite that runs the agents |
| TC-002.3 skipped where PyYAML is absent | Low | Install PyYAML in CI |
