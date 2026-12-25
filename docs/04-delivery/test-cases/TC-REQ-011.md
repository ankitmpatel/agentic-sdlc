---
doc_id: TC-REQ-011
title: Test cases — REQ-011 AI requirements and design standard
req: REQ-011
based_on: PRD-v1.2
created: 2026-12-25
updated: 2026-12-25
---

# Test cases — REQ-011 AI requirements and design standard

## Revision history
| Date | Author | Change | Reason |
|---|---|---|---|
| 2026-12-25 | main session (Claude) | Initial test cases, written before implementation | PRD-v1.2, TECH-DESIGN v1.0 |

## Test cases
All automated cases go in `tests/setup.test.sh`. Unless a step says otherwise, the starting point is an empty temporary folder.

| TC | AC | Type | Title | Steps | Expected result | Mode | Automated test | Last result |
|---|---|---|---|---|---|---|---|---|
| TC-011.1 | AC-011.1 | Positive | PRD template has the AI behavior fields | Read PRD-template.md | Intended use, prohibited uses, quality targets, latency and cost, failure behavior present | Auto | | Not run |
| TC-011.2 | AC-011.1 | Negative | Fields are limited to AI REQs | Read PRD-template.md | Block is marked for AI REQs only | Auto | | Not run |
| TC-011.3 | AC-011.2 | Positive | Design template has the AI section | Read tech-design-template.md | All nine topics present | Auto | | Not run |
| TC-011.4 | AC-011.2 | Error | Provider failure must be designed | Read tech-design-template.md | Section asks for timeout, provider outage and invalid output | Auto | | Not run |
| TC-011.5 | AC-011.3 | Positive | RAG topics present | Read tech-design-template.md | Ownership, chunking, freshness, access control, grounding present | Auto | | Not run |
| TC-011.6 | AC-011.3 | Security | Retrieval respects user access | Read ai-standards | Rule: filter by the user's permissions before content reaches the model | Auto | | Not run |
| TC-011.7 | AC-011.4 | Positive | Prompt and model versioning rule | Read ai-standards | Prompts, model IDs and settings are in the repo and linked to a REQ | Auto | | Not run |
| TC-011.8 | AC-011.4 | Negative | Untracked prompt change is a finding | Read review-pr | AI section checks for unversioned prompts and model settings | Auto | | Not run |
