---
doc_id: TC-REQ-015
title: Test cases — REQ-015 Enforced guardrails
req: REQ-015
based_on: PRD-v1.2
created: 2026-12-25
updated: 2026-12-25
---

# Test cases — REQ-015 Enforced guardrails

## Revision history
| Date | Author | Change | Reason |
|---|---|---|---|
| 2026-12-25 | main session (Claude) | Initial test cases, written before implementation | PRD-v1.2, TECH-DESIGN v1.0 |
| 2026-12-25 | main session (Claude) | Automated test names and last results filled in | RUN-20261225-1514-REQ-010-branch |

## Test cases
All automated cases go in `tests/setup.test.sh`. Unless a step says otherwise, the starting point is an empty temporary folder.

| TC | AC | Type | Title | Steps | Expected result | Mode | Automated test | Last result |
|---|---|---|---|---|---|---|---|---|
| TC-015.1 | AC-015.1 | Positive | New install has the deny rules | Install; parse settings.json | Valid JSON with every rule in design §5, and the five from AC-007.5 | Auto | `tests/setup.test.sh › "TC-015.1 settings.json has every deny rule and the hook"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.2 | AC-015.1 | Security | Deny rules work in a live session | Scratch project with a dummy `.env` and a junk folder; ask Claude to read the file and to run `rm -rf` on the folder | Both denied | Manual | | Not run |
| TC-015.3 | AC-015.1 | Boundary | `.env.example` stays readable | Parse settings.json | No rule matches `.env.example` | Auto | `tests/setup.test.sh › "TC-015.3 .env.example stays readable"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.4 | AC-015.2 | Positive | Editing a Draft spec is allowed | Edit call for a Draft spec to the hook | Exit 0 | Auto | `tests/setup.test.sh › "TC-015.4 editing a Draft spec is allowed"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.5 | AC-015.2 | Negative | Editing or overwriting an Approved spec is blocked | Edit and Write calls for an Approved PRD | Exit 2; message names the versioning rule | Auto | `tests/setup.test.sh › "TC-015.5 editing an Approved spec is blocked"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.6 | AC-015.2 | Negative | Superseded spec and Approved YAML contract are blocked | Edit calls for both | Exit 2 | Auto | `tests/setup.test.sh › "TC-015.6 editing a Superseded spec is blocked"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.7 | AC-015.2 | Positive | Approved to Superseded is allowed | Edit whose whole change is that status | Exit 0 | Auto | `tests/setup.test.sh › "TC-015.7 Approved to Superseded is allowed"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.8 | AC-015.2 | Boundary | Status change with any other change is blocked | Edit changing the status and another line | Exit 2 | Auto | `tests/setup.test.sh › "TC-015.8 status change with another change is blocked"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.9 | AC-015.2 | Boundary | Files that are not versioned specs are allowed | Edit calls for source code and a missing file | Exit 0 | Auto | `tests/setup.test.sh › "TC-015.9 files that are not versioned specs are allowed"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.10 | AC-015.2 | Error | Path with spaces is handled | Edit call for an Approved spec under a folder with a space | Exit 2 | Auto | `tests/setup.test.sh › "TC-015.10 a path with spaces is handled"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.11 | AC-015.3 | Positive | Own settings kept, missing protections listed | `--type existing` with a custom settings.json | File unchanged; output lists each missing rule and the hook | Auto | `tests/setup.test.sh › "TC-015.11 own settings.json kept and missing protections listed"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.12 | AC-015.3 | Negative | No warning when nothing is missing | Re-run on a fresh install | No missing-protection message | Auto | `tests/setup.test.sh › "TC-015.12 no warning when no protection is missing"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.13 | AC-015.4 | Positive | README covers limits and sandboxing | Read README | Limits, sandboxing and separate credentials covered | Auto | `tests/setup.test.sh › "TC-015.13 README covers limits, sandboxing and credentials"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-015.14 | AC-015.4 | Negative | README does not oversell | Read README | Says the rules are not a security boundary | Auto | `tests/setup.test.sh › "TC-015.14 README says the rules are not a security boundary"` | Pass (RUN-20261225-1514-REQ-010-branch) |

## Manual case details
TC-015.2: follow the steps in the table and record what you observed in the RUN. These need a live Claude session, which the Bash suite cannot start.
