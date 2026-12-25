# Progress — feature/REQ-010-ai-standards

- **Work items:** REQ-010 … REQ-016
- **Governing docs:** PRD-v1.2, TECH-DESIGN v1.0, TEST-PLAN v1.2, ADR-001, ADR-002
- **Role:** developer (done by the main session)
- **Started:** 2026-12-25
- **Status:** In Review
- **PR:** not yet

## Plan
- [x] Failing tests for every automated case
- [x] REQ-014, REQ-015: untrusted content, deny rules, spec hook
- [x] REQ-010 … REQ-013: classification and AI standards
- [x] REQ-016: CI template and this repository's workflow
- [x] Installer, README, CHANGELOG, version 2.2.0, re-install on this repository
- [ ] Manual cases: TC-010.9, TC-010.16, TC-013.10, TC-014.4, TC-015.2 (live session); TC-016.1, TC-016.2, TC-016.5 (GitHub)
- [ ] PR and independent review

## Log
| Date | Update |
|---|---|
| 2026-12-25 | Tests written first, then the implementation. Existing REQs unchanged |
| 2026-12-25 | Live agent scenarios were blocked by the auto mode check, so they were not run |

## Test evidence
| Date | Command | Result |
|---|---|---|
| 2026-12-25 | `bash tests/setup.test.sh` before code | 62 passed, 76 failed, 2 skipped |
| 2026-12-25 | `bash tests/setup.test.sh` after code, with PyYAML | 140 passed, 0 failed, 0 skipped (RUN-20261225-1514-REQ-010-branch) |

## Blockers and questions
- The manual cases need the human, or permission to run them.
