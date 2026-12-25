---
doc_id: TC-REQ-016
title: Test cases — REQ-016 Continuous integration and security scans
req: REQ-016
based_on: PRD-v1.2
created: 2026-12-25
updated: 2026-12-25
---

# Test cases — REQ-016 Continuous integration and security scans

## Revision history
| Date | Author | Change | Reason |
|---|---|---|---|
| 2026-12-25 | main session (Claude) | Initial test cases, written before implementation | PRD-v1.2, TECH-DESIGN v1.0 |
| 2026-12-25 | main session (Claude) | Automated test names and last results filled in | RUN-20261225-1514-REQ-010-branch |

## Test cases
All automated cases go in `tests/setup.test.sh`. Unless a step says otherwise, the starting point is an empty temporary folder.

| TC | AC | Type | Title | Steps | Expected result | Mode | Automated test | Last result |
|---|---|---|---|---|---|---|---|---|
| TC-016.1 | AC-016.1 | Positive | Suite runs on a pull request here | Open the PR | Workflow runs and passes on GitHub | Manual | | Not run |
| TC-016.2 | AC-016.1 | Negative | Failing test fails the workflow | Push a deliberately failing check on a throwaway branch, then remove it | Workflow is red | Manual | | Not run |
| TC-016.3 | AC-016.2 | Positive | `--ci github` installs the workflow | `--type new --ci github` | `.github/workflows/sdlc.yml` present with test, secret, dependency and static steps; `ci` is `github` in sdlc.json | Auto | `tests/setup.test.sh › "TC-016.3 --ci github installs the workflow and records it"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-016.4 | AC-016.2 | Negative | Not installed unless chosen; bad value rejected | Install without `--ci`; then `--ci jenkins` in an empty folder | No workflow; second run exits non-zero and installs nothing | Auto | `tests/setup.test.sh › "TC-016.4 no workflow without --ci"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-016.5 | AC-016.2 | Error | Scans catch a planted secret and pass clean code | Scratch GitHub repository | Secret scan fails, then passes after removal | Manual | | Not run |
| TC-016.6 | AC-016.2 | Boundary | Existing workflow is kept and choice is remembered | Edit sdlc.yml; re-run without `--ci` | Edit kept; `ci` still `github` | Auto | `tests/setup.test.sh › "TC-016.6 customized workflow and recorded choice kept on re-run"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-016.7 | AC-016.3 | Positive | Eval step runs with an AI REQ | Run the workflow's detection script on a PRD with `Yes – standard` | Reports AI present | Auto | `tests/setup.test.sh › "TC-016.7 eval detection finds an AI REQ"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-016.8 | AC-016.3 | Negative | Eval step skipped without an AI REQ | Same script with only `No`, and on the unedited PRD template | Reports none | Auto | `tests/setup.test.sh › "TC-016.8 eval detection ignores non-AI REQs"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-016.9 | AC-016.4 | Positive | Installer output explains how to activate CI | `--ci github` | Says that the workflow starts when pushed and may use paid minutes | Auto | `tests/setup.test.sh › "TC-016.9 output explains CI activation and cost"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-016.10 | AC-016.4 | Negative | Git and GitHub untouched with `--ci` | Git repo; install with `--ci github` | HEAD, branch and index unchanged; no `gh` or git commands in the script | Auto | `tests/setup.test.sh › "TC-016.10 --ci github leaves git and GitHub untouched"` | Pass (RUN-20261225-1514-REQ-010-branch) |

## Manual case details
TC-016.1, TC-016.2, TC-016.5: follow the steps in the table and record what you observed in the RUN. These need GitHub to run the workflow.
