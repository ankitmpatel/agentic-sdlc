---
doc_id: TECH-DESIGN
title: Technical Design — <project>
version: 1.0
status: Draft
owner: <human owner>
created: YYYY-MM-DD
updated: YYYY-MM-DD
approved_by:
approved_on:
supersedes:
prd: PRD-v1.0
api_contract: api-contract-v1.0.yaml
sources: [PRD-v1.0]
---

# Technical Design — <project>

## Revision history
| Version | Date | Author | Change | Reason |
|---|---|---|---|---|
| 1.0 | YYYY-MM-DD | planner (agent) | Initial draft | PRD-v1.0 |

## 1. Context and goals
<What this design delivers, for which PRD version, and the constraints it works within.>

## 2. Architecture overview
```mermaid
flowchart LR
  User --> Frontend --> API --> DB[(Database)]
```
| Component | Responsibility | Technology | New / existing |
|---|---|---|---|

## 3. REQ coverage
| REQ | Components | API operations | Data entities | Notes |
|---|---|---|---|---|
| REQ-001 | | `POST /...` | | |

## 4. Data model
| Entity | Field | Type | Constraints | Notes / personal data? |
|---|---|---|---|---|

<Migrations needed, indexes, retention.>

## 5. API
Contract: `api-contract-v1.0.yaml`. Summary:
| Operation | Purpose | Auth | REQs |
|---|---|---|---|

## 6. Key flows
<Sequence diagrams or numbered steps for the main and error paths.>

## 7. Security and privacy
<Authentication, authorization per role, input validation, secrets, personal-data handling, audit logging.>

## 8. Errors, logging and observability
<Error model, what is logged (never secrets or personal data), metrics, alerts.>

## 9. Non-functional requirements
| REQ | How it is met | How it is verified |
|---|---|---|

## 10. Testing strategy
| REQ | Acceptance criteria | Unit | Integration | E2E |
|---|---|---|---|---|
| REQ-001 | AC-001.1, AC-001.2 | ✓ | ✓ | AC-001.1 |

## 11. Rollout and migration
<Feature flags, data migration, backward compatibility, rollback plan.>

## 12. Decisions and alternatives
| ADR | Decision | Status |
|---|---|---|

## 13. Risks and open questions
| Item | Type (risk / Q-ID) | Mitigation / blocking |
|---|---|---|

## 14. AI design
<!-- Required when a REQ is AI (AGENTS.md §11, ai-standards skill). Otherwise write "N/A: no AI REQs". Repeat per AI REQ if they differ. -->
| Topic | Design |
|---|---|
| REQs and classification | <REQ-000, standard or high-risk> |
| Model choice | <model and exact version, why, alternatives: ADR-000> |
| Prompts | <files, versions, who may change them> |
| Context and data sources | <what the model is given, how it is selected and limited> |
| Tools and permissions | <each tool, the least access it needs, where that is enforced, which need human approval> |
| Output validation | <schema or checks before output is used or shown> |
| Fallback | <behavior on timeout, provider outage, rate limit, invalid output and refusal> |
| Monitoring | <quality, cost, latency and safety signals; alerts; how users report bad output> |
| Data sent to providers | <which data, which provider and region, retention, use for training> |
| Cost and latency | <estimate against the PRD limits, spending cap> |

**With retrieval (RAG), also:**
| Topic | Design |
|---|---|
| Source ownership | <which sources, who owns them, who approves changes> |
| Chunking and indexing | <chunk size, metadata, embedding model, index> |
| Freshness | <how updates and deletions reach the index, maximum delay> |
| Access control | <how each user's permissions are applied before content reaches the model> |
| Grounding and citations | <how answers cite sources, and what happens when nothing relevant is found> |
