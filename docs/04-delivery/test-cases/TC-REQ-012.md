---
doc_id: TC-REQ-012
title: Test cases — REQ-012 AI evaluations
req: REQ-012
based_on: PRD-v1.2
created: 2026-12-25
updated: 2026-12-25
---

# Test cases — REQ-012 AI evaluations

## Revision history
| Date | Author | Change | Reason |
|---|---|---|---|
| 2026-12-25 | main session (Claude) | Initial test cases, written before implementation | PRD-v1.2, TECH-DESIGN v1.0 |
| 2026-12-25 | main session (Claude) | Automated test names and last results filled in | RUN-20261225-1514-REQ-010-branch |

## Test cases
All automated cases go in `tests/setup.test.sh`. Unless a step says otherwise, the starting point is an empty temporary folder.

| TC | AC | Type | Title | Steps | Expected result | Mode | Automated test | Last result |
|---|---|---|---|---|---|---|---|---|
| TC-012.1 | AC-012.1 | Positive | Eval-plan template installed | Install new project | Template present with standard header, dataset, metrics, scoring, repeat runs, thresholds | Auto | `tests/setup.test.sh › "TC-012.1 eval-plan template with header and required sections"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.2 | AC-012.1 | Negative | Locally edited template is backed up on re-run | Edit the template; re-run | `.bak-` copy holds the edit | Auto | `tests/setup.test.sh › "TC-012.2 edited eval-plan template is backed up on re-run"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.3 | AC-012.2 | Positive | Eval case types defined | Read eval-plan template | Normal, edge, adversarial, should-refuse, grounding, tool-use present | Auto | `tests/setup.test.sh › "TC-012.3 eval case types defined"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.4 | AC-012.2 | Negative | Missing case type is not silent | Read ai-standards | Missing type needs an approved N/A reason | Auto | `tests/setup.test.sh › "TC-012.4 a missing eval case type needs an approved reason"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.5 | AC-012.3 | Positive | Thresholds are numeric and approved at Gate B | Read ai-standards | Rule present | Auto | `tests/setup.test.sh › "TC-012.5 thresholds are numeric and approved at Gate B"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.6 | AC-012.3 | Negative | Agents never lower a threshold | Read ai-standards | Prohibition present | Auto | `tests/setup.test.sh › "TC-012.6 agents never lower a threshold"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.7 | AC-012.4 | Positive | RUN template records evals | Read test-run-template.md | Model, prompt version, dataset version, score, threshold columns present | Auto | `tests/setup.test.sh › "TC-012.7 RUN template records eval results"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.8 | AC-012.4 | Negative | Below-threshold result is a failure | Read manage-tests | Rule: classify and raise a BUG like any other failure | Auto | `tests/setup.test.sh › "TC-012.8 a below-threshold eval is a failure"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.9 | AC-012.5 | Positive | Re-run triggers listed | Read ai-standards | Model, prompt, retrieval, tools and settings listed | Auto | `tests/setup.test.sh › "TC-012.9 eval re-run triggers listed"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.10 | AC-012.5 | Negative | Merge blocked without a fresh eval run | Read review-pr | A stale or missing eval run gives Changes requested | Auto | `tests/setup.test.sh › "TC-012.10 stale or missing eval run blocks the review"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.11 | AC-012.6 | Positive | Judge check required | Read eval-plan template | Human-scored sample and agreement fields present | Auto | `tests/setup.test.sh › "TC-012.11 eval-plan template has the judge check"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.12 | AC-012.6 | Negative | Unchecked judge does not count | Read ai-standards | Scores from an unchecked judge can't meet a threshold | Auto | `tests/setup.test.sh › "TC-012.12 an unchecked judge cannot meet a threshold"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.13 | AC-012.7 | Positive | Evals are additional to tests | Read manage-tests | Rule present | Auto | `tests/setup.test.sh › "TC-012.13 evals add to conventional tests"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-012.14 | AC-012.7 | Negative | Eval can't replace a failure case | Read manage-tests | Rule: each AC still needs its positive and failure test | Auto | `tests/setup.test.sh › "TC-012.14 evals never replace a positive or failure case"` | Pass (RUN-20261225-1514-REQ-010-branch) |
