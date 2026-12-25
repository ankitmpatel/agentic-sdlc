---
doc_id: PRD
title: Product Requirements — <project>
version: 1.0
status: Draft
owner: <human owner>
created: YYYY-MM-DD
updated: YYYY-MM-DD
approved_by:
approved_on:
supersedes:
brd: BRD-v1.0
sources: [SRC-001]
---

# Product Requirements — <project>

## Revision history
| Version | Date | Author | Change | Reason |
|---|---|---|---|---|
| 1.0 | YYYY-MM-DD | planner (agent) | Initial draft | SRC-001 |

## 1. Overview
<What this release delivers and for whom. Link to the business objectives (BO-#) in the BRD.>

## 2. Personas
| Persona | Description | Primary goals |
|---|---|---|

## 3. Scope of this version
**In scope:** REQ-001 … REQ-0NN
**Out of scope / deferred:** <items and the reason>

## 4. Requirements

### REQ-001 — <short title>
- **Story:** As a <persona>, I want <capability> so that <benefit>.
- **Type:** Functional | Non-functional
- **AI:** No | Yes – standard | Yes – high-risk
- **Priority:** Must | Should | Could | Won't
- **Objective:** BO-1
- **Sources:** SRC-001
- **Status:** Proposed
- **Acceptance criteria:**
  - **AC-001.1** Given <context>, when <action>, then <observable result>.
  - **AC-001.2** Given …, when …, then ….
- **AI behavior:** <!-- Only for AI REQs (AGENTS.md §11). Delete it when AI is No. -->
  - Intended use: <who uses it, for what>
  - Prohibited uses: <what it must not do or be used for>
  - Quality targets: <numbers, for example "at least 90% of answers judged correct">
  - Latency and cost: <maximum response time, maximum cost per request or month>
  - When it is wrong, unsure or unavailable: <what the user sees and can do>
- **Business rules:** <rules stated by the source, or "none">
- **Dependencies:** <other REQs, systems, data>
- **Open questions:** <Q-IDs, or "none">
- **Change history:** <"v1.1: AC-001.2 changed per CR-002", or "none">

<!-- Repeat for each REQ. Non-functional REQs (performance, security, privacy, accessibility, availability) use the same format with Type: Non-functional and measurable criteria. -->

## 5. User flows and UX notes
<Key journeys, screens, states (empty / loading / error), copy requirements. No implementation details.>

## 6. Data and privacy
<What personal or sensitive data is involved, retention, consent, who may see what.>

## 7. Release and rollout
<Release grouping, feature flags, migration of existing users or data, training and communication.>

## 8. Risks
| Risk | Impact | Mitigation |
|---|---|---|

## 9. Open questions
| Q | Question | Affects | Blocking |
|---|---|---|---|
