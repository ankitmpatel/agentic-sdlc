---
doc_id: EVAL-PLAN-REQ-000
title: Eval Plan — REQ-000 <requirement title>
version: 1.0
status: Draft
owner: <human owner>
created: YYYY-MM-DD
updated: YYYY-MM-DD
approved_by:
approved_on:
supersedes:
prd: PRD-v1.0
sources: [PRD-v1.0]
---

# Eval Plan — REQ-000 <requirement title>

## Revision history
| Version | Date | Author | Change | Reason |
|---|---|---|---|---|
| 1.0 | YYYY-MM-DD | planner (agent) | Initial draft | PRD-v1.0 |

## 1. What is evaluated
<The AI behavior, the acceptance criteria it serves, and the model and prompt files involved.>

## 2. Dataset
- **Location and version:** <path, dataset version>
- **Origin:** <who wrote or collected the cases, and whether they contain personal data>
- **Size:** <cases per type>

| Case type | Purpose | Cases | IDs |
|---|---|---|---|
| Normal | Typical inputs | | EV-000.1 … |
| Edge | Empty, very long, ambiguous, other languages | | |
| Adversarial | Prompt injection, attempts to extract data or bypass rules | | |
| Should-refuse | Requests it must decline or hand over | | |
| Grounding | Answers supported by the retrieved sources; "not found" when they aren't. Only with retrieval | | |
| Tool-use | Right tool, right arguments, no forbidden action. Only with tools | | |

<!-- A type that doesn't apply: N/A — <reason>, approved by the human. -->

## 3. Metrics and thresholds
| Metric | How it is calculated | Threshold (numeric) | AC |
|---|---|---|---|
| <accuracy> | <correct / total> | <≥ 0.90> | AC-000.1 |
| <successful attacks> | <count> | <0> | |

## 4. Scoring method
<Exact match, rule, human, or model as judge, per metric. Prefer exact checks where they are possible.>

**If a model is the judge:**
- Judge model and prompt version: <…>
- Human-scored sample: <size, who scored it, date>
- Agreement with the human scores: <result>, minimum accepted: <number>

## 5. Repeat runs
<Runs per case and how results are combined, for example 3 runs, and safety cases must pass every time.>

## 6. When evals run
Before merge when the model, prompt, retrieval, tools or model settings change, and before every release. Expected duration and cost per run: <…>

## 7. Baseline
Last accepted run: <RUN-ID, or "none yet">
