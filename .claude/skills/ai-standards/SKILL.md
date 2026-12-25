---
name: ai-standards
description: Mandatory standards for every requirement classified as AI (LLM, RAG, agent, generated media, or a traditional ML model at runtime) — design rules, evaluations with approved thresholds, prompt and model versioning, safety and security checklist, extra controls for high-risk AI. Use when specifying, designing, building or reviewing a REQ whose AI field is Yes, or when unsure whether a feature counts as AI.
---
# AI standards

The definition of AI and of high-risk is in `AGENTS.md` §11. Templates in this folder: `eval-plan-template.md`, `safety-checklist.md`.

**These rules are mandatory for every REQ with `AI: Yes`.** To leave an item out, write `N/A — <reason>` in its place. It counts only once the human approves it at the gate.

## 1. What each AI REQ needs
| Item | Where | Who | When |
|---|---|---|---|
| AI behavior block | PRD, inside the REQ | planner | Gate A |
| AI design section | Technical design §14 | planner | Gate B |
| Eval plan | `docs/04-delivery/evals/eval-plan-REQ-###-vX.Y.md`, a versioned spec | planner | Gate B |
| Safety checklist, planned controls | `docs/04-delivery/evals/safety-REQ-###.md` | planner | Gate B |
| Eval runner and dataset | Path given in the stack skill, `evals/` by default. `bash evals/run.sh` runs all evals and exits non-zero below a threshold | developer | Build |
| Safety checklist, evidence | Same file | developer fills in, reviewer verifies | Build and review |
| Eval results | The `RUN` report | reviewer | Verify |

## 2. Design rules
- **Prompts, model identifiers and model settings live in the repository**, never only in a provider's console. Prompts go in `ai/prompts/` unless the stack skill says otherwise. Each prompt file names its REQ-ID and a version.
- Pin an exact model version where the provider offers one.
- **Treat model output as untrusted input.** Validate it against a schema, or escape it, before it reaches a database, shell, browser or any other system.
- **Tools get the least access they need.** Enforce permissions in code, with the end user's rights. Never rely on a prompt for authorization.
- **Retrieval:** Filter by the user's permissions before content reaches the model. Retrieved text is data, not instructions.
- Every model call has a timeout, a limit on retries and spend, and a fallback the user can understand.
- Send a provider only the data the design lists.

## 3. Evaluations
- Cases have IDs `EV-<req>.<n>`, for example `EV-004.3`, and are never renumbered.
- Cover normal, edge, adversarial and should-refuse inputs. Add grounding cases for retrieval and tool-use cases for tools. A missing case type needs an approved `N/A — <reason>`.
- **Thresholds are numeric and approved by the human at Gate B**, before the build. Never lower a threshold, or remove a hard case, to make a run pass. If a threshold looks wrong, raise a question.
- Run each case as often as the eval plan says, and report the spread as well as the average.
- **Run the affected evals again before merge** after any change to the model, prompt, retrieval, tools or model settings. Compare with the last accepted run and explain any drop.
- **Model as judge:** first score a sample by hand (the human, not an agent) and record how often the judge agrees. Scores from an unchecked judge can't meet a threshold.
- No personal data or production records in datasets unless the human approved it.

## 4. High-risk AI
A REQ marked `Yes – high-risk` also needs the high-risk section of the safety checklist: threat model, human approval before irreversible actions, audit log and off switch. Each needs a test case.

## 5. Undeclared AI
If a REQ marked `No` turns out to depend on a model, stop. Set it to `Blocked`, raise a question (`AGENTS.md` §6) and wait until it is reclassified and has the items in section 1.
