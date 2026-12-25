---
doc_id: TC-REQ-013
title: Test cases — REQ-013 AI safety and security standard
req: REQ-013
based_on: PRD-v1.2
created: 2026-12-25
updated: 2026-12-25
---

# Test cases — REQ-013 AI safety and security standard

## Revision history
| Date | Author | Change | Reason |
|---|---|---|---|
| 2026-12-25 | main session (Claude) | Initial test cases, written before implementation | PRD-v1.2, TECH-DESIGN v1.0 |

## Test cases
All automated cases go in `tests/setup.test.sh`. Unless a step says otherwise, the starting point is an empty temporary folder.

| TC | AC | Type | Title | Steps | Expected result | Mode | Automated test | Last result |
|---|---|---|---|---|---|---|---|---|
| TC-013.1 | AC-013.1 | Positive | Core checklist is complete | Read safety-checklist.md | All six risk areas present | Auto | | Not run |
| TC-013.2 | AC-013.1 | Negative | Every item needs an outcome | Read safety-checklist.md | Each row has evidence and status columns; blank is not allowed | Auto | | Not run |
| TC-013.3 | AC-013.2 | Positive | Output validation rule | Read ai-standards | Model output is validated before reaching another system | Auto | | Not run |
| TC-013.4 | AC-013.2 | Security | Dangerous sinks are named | Read ai-standards | Database, shell and browser named | Auto | | Not run |
| TC-013.5 | AC-013.3 | Positive | Least access for tools | Read ai-standards | Rule present | Auto | | Not run |
| TC-013.6 | AC-013.3 | Security | Prompt-only authorization is forbidden | Read ai-standards | Prohibition present | Auto | | Not run |
| TC-013.7 | AC-013.4 | Positive | High-risk controls present | Read safety-checklist.md | Threat model, human approval, audit log, off switch present | Auto | | Not run |
| TC-013.8 | AC-013.4 | Boundary | High-risk controls are not forced on standard AI | Read safety-checklist.md | Section marked for high-risk only | Auto | | Not run |
| TC-013.9 | AC-013.5 | Positive | Reviewer has the AI checklist | Read review-pr | AI section present and part of the verdict rule | Auto | | Not run |
| TC-013.10 | AC-013.5 | Negative | Reviewer blocks an incomplete AI REQ | Scratch project; AI REQ branch with no eval run; ask for a review | Verdict is Changes requested and names the missing eval | Manual | | Not run |

## Manual case details
TC-013.10: follow the steps in the table and record what you observed in the RUN. These need a live Claude session, which the Bash suite cannot start.
