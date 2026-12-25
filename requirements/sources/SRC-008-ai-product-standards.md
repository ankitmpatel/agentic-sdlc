---
src_id: SRC-008
title: One framework for standard software and AI products, with mandatory AI standards
channel: chat
from: Project owner
participants: Claude (main session)
received: 2026-12-25
captured: 2026-12-25
captured_by: main session (Claude)
reference: Claude Code chat session; the owner pasted a summary of a video about a 6-stage AI SDLC (video title and link not given)
attachments: none
type: New
status: Incorporated (PRD-v1.2)
linked: [REQ-010, REQ-011, REQ-012, REQ-013, REQ-014, REQ-015, REQ-016, Q-005, Q-006, Q-007]
---

# SRC-008 — One framework for standard software and AI products, with mandatory AI standards

## Summary
The owner compared the framework with a video on a 6-stage AI SDLC, then decided that it must cover both standard software and AI products. If any element is an AI product, it has to follow the AI standards.

## Extracted items
| # | Statement | Type | Related ID | Notes / conflicts / ambiguity |
|---|---|---|---|---|
| 1 | "design this that will cover both standarrd softare as well as ai products" | New | REQ-010 | One framework, not a separate edition |
| 2 | "if any element is ai product that it has to follow the standards" | New | REQ-010 … REQ-013 | Mandatory, triggered per element. "AI product" is not defined: Q-005. Whether the depth varies with risk: Q-007 |
| 3 | Video stages 2 and 3: AI system design, context engineering | New | REQ-011 | Reference material, adopted through the owner's direction in item 2 |
| 4 | Video stage 5: LLM evaluations for accuracy, grounding, policy compliance and tool use | New | REQ-012 | As above |
| 5 | Video stage 6: prompt injection defences, scoped permissions, human approvals | New | REQ-013, REQ-014, REQ-015 | As above |
| 6 | Video stage 6: dependency scanning, static analysis; stage 5: continuous testing | New | REQ-016 | How it ships: Q-006, because of DEC-004 |
| 7 | Video stages 1 and 4 | Info | REQ-001, REQ-003, REQ-005 | Already covered, apart from enforced permissions (REQ-015) |

## Questions raised
- Q-005 — What counts as AI?
- Q-006 — How should CI and security scans ship?
- Q-007 — One AI standard, or extra controls for high-risk AI?

## Original content
Redactions: none

Message 1:

```text
i came across one video, think through in details, do not directly judge, i'll paste some summary of the content, does it fit to current progress? how much it covers? any scope of improvment? if not, you can straight say that.


Here are the summary of that video,

The video explains how the software development lifecycle (SDLC) is evolving with AI coding agents and breaks down a 6-stage AI SDLC (0:17-0:36, 4:51-5:03).

Traditional SDLC & Shift: Traditional workflows involve business analysts, product managers, architects, developers, QA, security, DevOps, and operations (0:52-1:36, 2:54-3:37). While core engineering responsibilities remain, AI agents now assist across tasks, shifting engineers from manual coding to orchestration and verification rather than relying on single-prompt "vibe coding" (3:37-4:50, 8:27-9:05).
Stage 1 – AI-Assisted Requirement Engineering: Agents help analyze customer input, spot missing details, and draft initial requirements, while humans validate business assumptions and define functional, non-functional, security, and success criteria (5:03-7:48).
Stage 2 – Spec-Driven Development & AI System Design: Engineers define architecture, schemas, API contracts, and acceptance criteria upfront instead of iterating blindly through prompts, evaluating trade-offs and system design decisions (7:49-10:34).
Stage 3 – Context Engineering: Structured project knowledge is supplied to agents using five techniques—write, select, compress, isolate, and inspect—so models get the right context at the right time (10:35-13:24).
Stage 4 – Agentic Development & Harness Engineering: Single or specialized multi-agent teams execute tasks within an environment or "harness" that manages tools, permissions, execution boundaries, and recovery loops (13:25-15:41).
Stage 5 – Continuous Testing & Evals: Traditional unit, integration, end-to-end, performance, and regression tests are paired with LLM evaluations to check probabilistic outputs for accuracy, grounding, policy compliance, and tool use (15:42-16:57).
Stage 6 – AI Safety & Security by Design: Risks like rogue agent actions or database deletion require sandboxing, dependency scanning, static analysis, prompt injection defenses, scoped permissions, and human approvals (0:00-0:16, 16:58-18:37).
The speaker demonstrates a RAG project repository built with coding agents across progressive branches and Git workflows from local setup to CI/CD and production, concluding with a focus on AI system design and LLM security (18:38-20:59).
```

Message 2:

```text
before that, this summary looks focusing on AI project development cycle
```

Message 3:

```text
I want design this that will cover both standarrd softare as well as ai products, if any element is ai product that it has to follow the standards.
```
