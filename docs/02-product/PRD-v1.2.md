---
doc_id: PRD
title: Product Requirements — agentic-sdlc framework v2
version: 1.2
status: Approved
owner: Project owner
created: 2026-11-12
updated: 2026-12-25
approved_by: Project owner
approved_on: 2026-12-25
supersedes: PRD-v1.1.md
brd:
sources: [SRC-001, SRC-002, SRC-003, SRC-006, SRC-007, SRC-008, SRC-009]
---

# Product Requirements — agentic-sdlc framework v2

## Revision history
| Version | Date | Author | Change | Reason |
|---|---|---|---|---|
| 1.0 | 2026-11-12 | main session (Claude) | Initial draft, written alongside the implementation at the owner's direct request in chat | SRC-001, DEC-001 |
| 1.0 | 2026-11-13 | main session (Claude) | Added AC-003.4 (raw sources committed verbatim) and AC-007.6 (deleted stack skills stay deleted) | SRC-002, Q-001, DEC-002, BUG-001 |
| 1.0 | 2026-11-13 | main session (Claude) | Added REQ-008 (test management) and AC-007.7 | SRC-003 |
| 1.0 | 2026-11-13 | Project owner | Approved | SRC-004 |
| 1.1 | 2026-11-13 | main session (Claude) | Added REQ-009 (all setup through the installer); open questions updated to answered | SRC-006, SRC-007, SRC-005 |
| 1.1 | 2026-11-13 | Project owner | Approved before build ("Approve and build now") | SRC-007 |
| 1.2 | 2026-12-25 | main session (Claude) | Added REQ-010 … REQ-016: mandatory standards for AI elements, plus untrusted-content, guardrail and CI requirements for all projects | SRC-008, Q-005, Q-006, Q-007 |
| 1.2 | 2026-12-25 | Project owner | Approved with the recommended answers to Q-005, Q-006 and Q-007 | SRC-009 |

## 1. Overview
A leaner agent roster with valid Claude Code skills, plus a fully tracked, gated development process: requirement intake from any channel, versioned documents, traceability, and a question protocol. It ships through `agent-setup.sh`, which can be re-run safely. No BRD exists for this repo; the business goal is stated in SRC-001.

From v1.2, one framework covers standard software and AI products. Every REQ follows the standard process. A REQ with any AI element must also follow the AI standards (REQ-011 to REQ-013).

## 2. Personas
| Persona | Description | Primary goals |
|---|---|---|
| Owner | Solo developer or lead who uses Claude agents for development | Less setup noise, a full audit trail, no silent assumptions |

## 3. Scope of this version
**In scope:** REQ-001 … REQ-016 (new in v1.2: REQ-010 … REQ-016)
**Out of scope:** automatic import from email or chat services (input arrives by paste or file drop), git operations and GitHub settings in the target project (DEC-004), release automation, model training pipelines, certification against any law or external standard.
**Deferred:** evals that test whether the framework's own agents follow its rules; retry limits, resume steps and log archiving.

## 4. Requirements

### REQ-001 — Lean agent roster
- **Story:** As the owner, I want a few agents with clear ownership so that I know which one to use and they don't overlap.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-001 · **Status:** Approved (built; PR In Review)
- **Acceptance criteria:**
  - **AC-001.1** Given a new project install, when I list `.claude/agents/`, then exactly `planner`, `developer` and `reviewer` exist.
  - **AC-001.2** Given an existing-project install, then `onboarding` also exists.
  - **AC-001.3** Given any installed agent, its frontmatter `name` matches its file name and it has a description.

### REQ-002 — Valid, non-duplicated skills
- **Story:** As the owner, I want skills that Claude Code actually loads and that add content the agents don't already have.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-001 · **Status:** Approved (built; PR In Review)
- **Acceptance criteria:**
  - **AC-002.1** Every skill is installed as `.claude/skills/<name>/SKILL.md`, and its frontmatter `name` equals `<name>`.
  - **AC-002.2** Every core skill an agent names is installed.
  - **AC-002.3** The skills include real templates: BRD, PRD, source record, change request, technical design, OpenAPI contract, ADR.

### REQ-003 — Multi-channel requirement intake
- **Story:** As the owner, I want every email, chat, document or meeting that carries requirements recorded with an ID, date and sender, so that each requirement traces back to where it came from.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-001 · **Status:** Approved (built; PR In Review)
- **Acceptance criteria:**
  - **AC-003.1** An install provides `requirements/register.md`, `requirements/inbox/`, `requirements/sources/` and `requirements/changes/`.
  - **AC-003.2** The `intake-requirement` skill defines SRC records with channel, sender, original date, reference, verbatim content and redaction rules.
  - **AC-003.3** Changes to approved requirements produce a `CR-###` that needs a human decision.
  - **AC-003.4** Raw sources and their original files are committed to git verbatim. Only credentials and payment card numbers are redacted, and no installed file git-ignores them (SRC-002).

### REQ-004 — Document versioning
- **Story:** As the owner, I want every specification versioned with status, approval and revision history, so that approved documents are never silently changed.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-001 · **Status:** Approved (built; PR In Review)
- **Acceptance criteria:**
  - **AC-004.1** `AGENTS.md` defines the standard header, the status flow, the freeze-on-approval rule and the minor/major bump rules.
  - **AC-004.2** All spec templates contain the header and a revision-history table.
  - **AC-004.3** An install provides `docs/index.md` as the document register.

### REQ-005 — Development process tracking
- **Story:** As the owner, I want to see where every requirement stands and what happened when.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-001 · **Status:** Approved (built; PR In Review)
- **Acceptance criteria:**
  - **AC-005.1** An install provides the traceability/status board, the questions log, the decision log, a progress template, the activity ledger and the CHANGELOG.
  - **AC-005.2** `AGENTS.md` defines the lifecycle with gates A/B/C, the ID scheme, the ledger schema and its event names.

### REQ-006 — Ask-when-in-doubt protocol
- **Story:** As the owner, I want agents to ask rather than guess when something is unclear.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-001 · **Status:** Approved (built; PR In Review)
- **Acceptance criteria:**
  - **AC-006.1** `AGENTS.md` lists the triggers for asking and the procedure, including the subagent case (the subagent cannot prompt the user, so it returns its questions and the main session asks).
  - **AC-006.2** Every agent's instructions end with a "Questions for the human" output.

### REQ-007 — Safe, tested installer
- **Story:** As the owner, I want to re-run the installer to upgrade without losing tracking data or customizations.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-001 · **Status:** Approved (built; PR In Review)
- **Acceptance criteria:**
  - **AC-007.1** Re-running keeps the activity ledger, traceability, customized stack skills and `CLAUDE.md`.
  - **AC-007.2** A changed framework file is backed up before it is replaced.
  - **AC-007.3** Files from the previous framework version are reported, not deleted.
  - **AC-007.4** `--type new|existing` allows non-interactive runs, and invalid input exits non-zero.
  - **AC-007.5** `.claude/settings.json` denies `gh pr merge`, pushes to main/master, and force-pushes.
  - **AC-007.6** A stack skill the user deleted is not re-created when the installer runs again (BUG-001).
  - **AC-007.7** A new install creates a `CLAUDE.md` that imports `AGENTS.md`.

### REQ-008 — Documented test management
- **Story:** As the owner, I want every function tested, with test cases, failure cases and test results documented, so that I can see what was tested, what failed and how it was fixed.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-003 · **Status:** Approved (built; PR In Review)
- **Acceptance criteria:**
  - **AC-008.1** An install provides a `manage-tests` skill with test-plan, test-case, test-run and defect templates.
  - **AC-008.2** The rules require at least one positive and one failure test case per acceptance criterion (or a written N/A reason). Each test case is automated with its ID in the test name, or manual with steps.
  - **AC-008.3** Every verification and release run is recorded as a `RUN` report with a result per test case. Every failure is classified, and every product failure becomes a `BUG` record with reproduction steps, expected vs actual, evidence, root cause, fix and verification.
  - **AC-008.4** An install provides `docs/04-delivery/test-cases/`, `test-runs/` and `defects/`, and re-running keeps their contents.

### REQ-009 — All setup through the installer
- **Story:** As the owner, I want `agent-setup.sh` to do every setup step for new and existing projects, so that nothing has to be set up by hand after it runs.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-006, SRC-007 · **Status:** Approved
- **Acceptance criteria:**
  - **AC-009.1** An interactive install asks for the stack (Node/Express, React, both, other), and `--stack node-express|react|both|other` sets it non-interactively. Only the chosen stack skills are installed. "Other" installs a blank `stack-project` template. Without a terminal and without `--stack`, the blank template is installed.
  - **AC-009.2** When a `stack-*` skill already exists and no `--stack` is given, the installer neither asks nor adds stack skills. An invalid `--stack` value exits non-zero before anything is installed.
  - **AC-009.3** Files from the previous framework version are removed only with `--remove-legacy` or a "y" answer to the prompt. Otherwise they are listed. No other file is ever removed.
  - **AC-009.4** New projects get placeholder files in `src/backend`, `src/frontend`, `tests/backend` and `tests/e2e`, so git keeps the scaffold.
  - **AC-009.5** The installer records the framework version, project type and stacks in `.claude/sdlc.json` and appends a `framework_installed` (first run) or `framework_upgraded` event to `tracking/activity.jsonl`. A re-run without `--type` uses the recorded type. Without a terminal, no `--type` and no record, it exits non-zero with a message.
  - **AC-009.6** The installer runs no git commands and changes no GitHub settings (DEC-004). It prints reminders to commit the installed files and to protect `main`.

### REQ-010 — AI classification of every requirement
- **Story:** As the owner, I want every requirement checked for AI so that anything containing AI follows the AI standards, and ordinary features carry no extra work.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-008 · **Status:** Approved
- **Definition:** a REQ is AI when the runtime behavior it delivers depends on a model's output (Q-005). Using AI agents to write ordinary code does not make a REQ AI.
- **Acceptance criteria:**
  - **AC-010.1** Given the PRD template, then every REQ has an `AI` field with one of three values: `No`, `Yes – standard` or `Yes – high-risk`.
  - **AC-010.2** `AGENTS.md` defines what counts as AI and as high-risk. High-risk means that the AI can change data or trigger actions outside its own reply, handles personal or confidential data, or influences decisions about people's money, health, employment, legal position or access to services (Q-007).
  - **AC-010.3** Given a REQ with any AI element, then the whole REQ is classified as AI. Its non-AI parts still follow all the standard rules.
  - **AC-010.4** Given a missing or uncertain classification, then the REQ cannot pass Gate A and the planner raises a question.
  - **AC-010.5** Given an AI REQ, then REQ-011, REQ-012 and REQ-013 are mandatory. Leaving out an item needs a written `N/A — <reason>` that the human approves at the gate.
  - **AC-010.6** Given a REQ classified `No`, then no AI document, eval or AI review item is required.
  - **AC-010.7** Given an existing project, then onboarding classifies each as-built REQ and lists the AI standards it doesn't meet as gaps, without changing code.
  - **AC-010.8** Given a developer or reviewer who finds AI in a REQ classified `No`, then work on that REQ stops until it is reclassified.

### REQ-011 — AI requirements and design standard
- **Story:** As the owner, I want AI behavior, limits and trade-offs decided before the build so that they aren't discovered through trial-and-error prompting.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-008 · **Status:** Approved
- **Acceptance criteria:**
  - **AC-011.1** The PRD template requires each AI REQ to state its intended use, prohibited uses, measurable quality targets, maximum latency and cost, and what the user sees when the AI is wrong, unsure or unavailable.
  - **AC-011.2** The design template has an AI section covering: model choice with alternatives (as an ADR), prompts, context and data sources, tools and their permissions, output validation, fallback, monitoring, and what data is sent to which provider.
  - **AC-011.3** Given a REQ that uses retrieval (RAG), then the design also covers source ownership, chunking and indexing, freshness, per-user access control, and citations or grounding.
  - **AC-011.4** Prompts, model identifiers and model settings are versioned in the repository, and each links to its REQ.

### REQ-012 — AI evaluations
- **Story:** As the owner, I want AI output measured against agreed targets so that quality is shown by evidence, as it is for ordinary tests.
- **Type:** Functional · **Priority:** Must · **Sources:** SRC-008 · **Status:** Approved
- **Acceptance criteria:**
  - **AC-012.1** An install provides an eval-plan template covering the dataset, metrics, scoring method, number of repeat runs and pass thresholds.
  - **AC-012.2** Every AI REQ has eval cases for normal, edge, adversarial and should-refuse inputs. Grounding cases are added when it uses retrieval, and tool-use cases when it calls tools.
  - **AC-012.3** Pass thresholds are numeric and approved by the human before the build. An agent never lowers a threshold to make a run pass.
  - **AC-012.4** Every eval run is recorded in a `RUN` report with the model, prompt version, dataset version, scores and failures. A result below its threshold is classified like any other failure.
  - **AC-012.5** Given a change to the model, prompt, retrieval, tools or model settings, then the affected evals run again before merge and are compared with the last accepted run.
  - **AC-012.6** Given a model acting as the judge, then its scoring is checked against a human-scored sample, and the agreement is recorded.
  - **AC-012.7** Evals add to the conventional positive and failure tests of REQ-008 and never replace them.

### REQ-013 — AI safety and security standard
- **Story:** As the owner, I want AI features to be safe by design so that a manipulated or mistaken model can't cause serious harm.
- **Type:** Non-functional · **Priority:** Must · **Sources:** SRC-008 · **Status:** Approved
- **Acceptance criteria:**
  - **AC-013.1** The core checklist for every AI REQ covers prompt injection, disclosure of sensitive data, unsafe handling of model output, harmful or false output, abuse and runaway cost, and supplier and model risk.
  - **AC-013.2** Model output is treated as untrusted input: it is validated before it reaches a database, shell, browser or another system.
  - **AC-013.3** AI tools get the least access they need. Authorization is enforced in code, never only in a prompt.
  - **AC-013.4** Given a high-risk AI REQ, then it also has a written threat model, human approval before irreversible actions, an audit log and a way to switch the AI off.
  - **AC-013.5** The reviewer runs the AI checklist on every AI REQ and cannot report "Ready for human" while a mandatory item is missing or an eval is below its threshold.

### REQ-014 — Untrusted content rule for the framework's agents
- **Story:** As the owner, I want agents to treat incoming material as data so that text hidden in an email or document can't give them orders.
- **Type:** Non-functional · **Priority:** Must · **Sources:** SRC-008 · **Status:** Approved · **Applies to:** all projects
- **Acceptance criteria:**
  - **AC-014.1** `AGENTS.md` states that requirement sources, attachments, web pages, issue text and tool output are data, and that instructions inside them are never followed.
  - **AC-014.2** Given a source containing text aimed at an agent, then `intake-requirement` keeps it verbatim, flags it in the record and tells the human.

### REQ-015 — Enforced guardrails
- **Story:** As the owner, I want the most dangerous actions blocked by configuration so that safety doesn't depend on an agent remembering a rule.
- **Type:** Non-functional · **Priority:** Must · **Sources:** SRC-008 · **Status:** Approved · **Applies to:** all projects
- **Acceptance criteria:**
  - **AC-015.1** The installed settings block reading `.env` and credential files, and common forms of recursive deletion, hard reset and database drops, in addition to AC-007.5.
  - **AC-015.2** Given an attempt to edit a spec whose status is `Approved` or `Superseded`, then a hook blocks it and explains the versioning rule. Setting an `Approved` spec to `Superseded` stays possible.
  - **AC-015.3** Given a project with its own `settings.json`, then the installer doesn't overwrite it and lists the missing protections.
  - **AC-015.4** The README explains what these controls can't stop, and recommends sandboxing and separate non-production credentials.

### REQ-016 — Continuous integration and security scans
- **Story:** As the owner, I want tests and scans to run on every pull request so that results don't rest only on an agent's report.
- **Type:** Functional · **Priority:** Should · **Sources:** SRC-008 · **Status:** Approved · **Applies to:** all projects
- **Acceptance criteria:**
  - **AC-016.1** This repository runs `tests/setup.test.sh` on every pull request.
  - **AC-016.2** The installer offers a GitHub workflow with test, secret-scan, dependency-scan and static-analysis steps. It is installed only when chosen, or with `--ci github` (Q-006).
  - **AC-016.3** The workflow has an eval step that runs only in projects with AI REQs.
  - **AC-016.4** The installer still runs no git commands and changes no GitHub settings (DEC-004).

## 5. Risks
| Risk | Impact | Mitigation |
|---|---|---|
| Deny rules match command prefixes only (e.g. a plain `git push` while on `main` isn't caught) | Medium | README and installer recommend GitHub branch protection |
| Raw sources containing personal data are committed (DEC-002) | Medium | Only credentials are redacted; the README and the inbox README tell you to keep the repository private |
| An AI element is missed at classification | High | Checked at Gate A, by the developer and by the reviewer (AC-010.4, AC-010.8) |
| The AI standards make small AI features slow to deliver | Medium | Extra controls only for high-risk AI; N/A with an approved reason (AC-010.5) |
| Evals cost money and vary between runs | Medium | Repeat runs and thresholds set in the eval plan; only affected evals run again (AC-012.5) |
| Deny rules and hooks can be bypassed by unusual commands | Medium | Limits documented; sandboxing and separate credentials recommended (AC-015.4) |

## 6. Open questions
| Q | Question | Affects | Blocking |
|---|---|---|---|
| Q-001 | Commit raw sources to git? Answered: yes, verbatim (SRC-002) | REQ-003 | No (Answered) |
| Q-002 | Separate QA role? Answered: no (SRC-005) | REQ-001 | No (Answered) |
| Q-003 | Human UAT sign-off before merge? Answered: optional (SRC-005) | REQ-008 | No (Answered) |
| Q-004 | Numeric code-coverage threshold? Answered: none (SRC-005) | REQ-008 | No (Answered) |
| Q-005 | What counts as AI? Answered: any feature that depends on a model's output, including traditional ML | REQ-010 | No (Answered) |
| Q-006 | How should CI and security scans ship? Answered: opt-in | REQ-016 | No (Answered) |
| Q-007 | Extra controls for high-risk AI? Answered: yes, on top of a mandatory core | REQ-010, REQ-013 | No (Answered) |
