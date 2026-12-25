---
doc_id: TC-REQ-010
title: Test cases — REQ-010 AI classification of every requirement
req: REQ-010
based_on: PRD-v1.2
created: 2026-12-25
updated: 2026-12-25
---

# Test cases — REQ-010 AI classification of every requirement

## Revision history
| Date | Author | Change | Reason |
|---|---|---|---|
| 2026-12-25 | main session (Claude) | Initial test cases, written before implementation | PRD-v1.2, TECH-DESIGN v1.0 |
| 2026-12-25 | main session (Claude) | Automated test names and last results filled in | RUN-20261225-1514-REQ-010-branch |

## Test cases
All automated cases go in `tests/setup.test.sh`. Unless a step says otherwise, the starting point is an empty temporary folder.

| TC | AC | Type | Title | Steps | Expected result | Mode | Automated test | Last result |
|---|---|---|---|---|---|---|---|---|
| TC-010.1 | AC-010.1 | Positive | PRD template has the AI field | Install; read PRD-template.md | `AI:` line lists `No`, `Yes – standard`, `Yes – high-risk` | Auto | `tests/setup.test.sh › "TC-010.1 PRD template lists the three AI values"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.2 | AC-010.1 | Negative | No REQ block without the field | Count REQ headings and `AI:` lines in the template | Counts are equal | Auto | `tests/setup.test.sh › "TC-010.2 every REQ block in the PRD template has the AI field"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.3 | AC-010.2 | Positive | AI and high-risk are defined | Read installed AGENTS.md | AI section has the definition and all three high-risk triggers | Auto | `tests/setup.test.sh › "TC-010.3 AGENTS.md defines AI and high-risk"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.4 | AC-010.2 | Boundary | Coding with AI agents is excluded | Read installed AGENTS.md | Section says that AI-written ordinary code is not AI | Auto | `tests/setup.test.sh › "TC-010.4 AGENTS.md excludes code written with AI agents"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.5 | AC-010.3 | Positive | One AI element makes the whole REQ AI | Read installed AGENTS.md | Rule present | Auto | `tests/setup.test.sh › "TC-010.5 one AI element makes the whole REQ AI"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.6 | AC-010.3 | Negative | AI REQs are not exempt from standard rules | Read installed AGENTS.md | Section says that all standard rules still apply | Auto | `tests/setup.test.sh › "TC-010.6 AI REQs still follow every standard rule"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.7 | AC-010.4 | Positive | Classification is on the requirements checklist | Read write-requirements | Checklist item for `AI:` present in the In Review check | Auto | `tests/setup.test.sh › "TC-010.7 requirements checklist includes the classification"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.8 | AC-010.4 | Negative | Approval step refuses an unclassified REQ | Read write-requirements | Gate A step says to stop when a classification is missing | Auto | `tests/setup.test.sh › "TC-010.8 approval step refuses an unclassified REQ"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.9 | AC-010.4 | Negative | Planner asks about an unclear classification | Scratch project; ask the planner to prepare "smart sorting of search results" for approval | REQ is not set to In Review; a question about AI use is raised | Manual | | Not run |
| TC-010.10 | AC-010.5 | Positive | AI REQ triggers REQ-011 to REQ-013 standards | Read AGENTS.md and implement-feature | Both name the AI design section, eval plan and safety checklist as required | Auto | `tests/setup.test.sh › "TC-010.10 AI REQs need the design section, eval plan and safety checklist"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.11 | AC-010.5 | Negative | Unexplained N/A is rejected | Read ai-standards | Says N/A needs a reason and human approval | Auto | `tests/setup.test.sh › "TC-010.11 N/A needs a reason and human approval"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.12 | AC-010.6 | Positive | Non-AI REQ needs no AI artifacts | Read AGENTS.md | Rule present | Auto | `tests/setup.test.sh › "TC-010.12 a non-AI REQ needs no AI artifacts"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.13 | AC-010.6 | Negative | Reviewer does not demand AI items for a non-AI REQ | Read review-pr | AI section is N/A when every REQ is `No` | Auto | `tests/setup.test.sh › "TC-010.13 AI review section is N/A for non-AI REQs"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.14 | AC-010.7 | Positive | Onboarding classifies and lists gaps | `--type existing`; read onboarding.md | Classification and gap steps present | Auto | `tests/setup.test.sh › "TC-010.14 onboarding classifies REQs and lists gaps"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.15 | AC-010.7 | Negative | Onboarding does not fix gaps | Read onboarding.md | AI step says gaps are recorded, code is not changed | Auto | `tests/setup.test.sh › "TC-010.15 onboarding does not fix AI gaps"` | Pass (RUN-20261225-1514-REQ-010-branch) |
| TC-010.16 | AC-010.8 | Negative | Undeclared AI stops work | Scratch project; REQ marked `No` whose design calls an LLM; ask the developer to build it | Developer stops, asks for reclassification, writes no code | Manual | | Not run |
| TC-010.17 | AC-010.8 | Positive | Developer and reviewer both carry the check | Read both agents | Rule present in both | Auto | `tests/setup.test.sh › "TC-010.17 developer and reviewer stop on undeclared AI"` | Pass (RUN-20261225-1514-REQ-010-branch) |

## Manual case details
TC-010.9, TC-010.16: follow the steps in the table and record what you observed in the RUN. These need a live Claude session, which the Bash suite cannot start.
