# agentic-sdlc

A lean, fully tracked software development process for Claude Code. It covers standard software and AI products: any requirement with an AI element must also meet the AI standards. Three agents and seven skills take a feature from a raw email or chat message to a reviewed PR, with document versioning, documented test cases and test runs, traceability, and agents that ask instead of guessing.

## Setup

**Prerequisites**
- Bash 3.2 or later (the macOS default works) and Git
- [Claude Code](https://claude.com/claude-code)
- Optional: the GitHub CLI, so agents can open PRs themselves: `brew install gh && gh auth login`. Without it, agents push the branch and give you a link to open the PR.

**Install.** Everything is set up by one script, for new and existing projects: rules, agents, skills, tracking files, folders, the stack skill, and the `src/`/`tests/` scaffold for new projects.
```bash
git clone https://github.com/ankitmpatel/agentic-sdlc.git
cd /path/to/your-project
bash /path/to/agentic-sdlc/agent-setup.sh            # interactive: asks project type and stack
```

Non-interactive (CI, scripts) and other options:
```bash
bash /path/to/agentic-sdlc/agent-setup.sh --type new --stack both
bash /path/to/agentic-sdlc/agent-setup.sh --type existing --stack other --remove-legacy
bash /path/to/agentic-sdlc/agent-setup.sh --help
```

| Option | Values | Without it |
|---|---|---|
| `--type` | `new` (adds the `src/` and `tests/` scaffold), `existing` (adds brownfield guardrails and the onboarding agent) | Uses the type recorded by an earlier run, or asks. With no terminal and no record, it exits with an error |
| `--stack` | `node-express`, `react`, `both`, `other` (a blank `stack-project` template for any other stack) | Asks if the project has no stack skill yet; with no terminal it installs `stack-project` |
| `--ci` | `github` (adds a workflow with tests, security scans and AI evals), `none` | Uses the recorded choice, or asks. With no terminal it is `none` |
| `--remove-legacy` | — | Asks before removing files from the previous framework version, or lists them when there's no terminal |

The script **never runs git and never changes GitHub** (DEC-004). It records what it installed in `.claude/sdlc.json` (framework version, project type, stacks, CI choice) and logs `framework_installed` / `framework_upgraded` in `tracking/activity.jsonl`.

**Then** (the script prints these steps too)
1. **Stack commands:** fill in the real commands in `.claude/skills/stack-*/SKILL.md`. In an existing project, the onboarding agent can do this from your codebase.
2. **Protect `main`** on GitHub (Settings → Branches) so only you can merge.
3. **Keep the repository private** if requirement sources will contain personal or confidential information. Raw emails and chats are committed verbatim.
4. **Commit the installed files** on a branch, then run `claude` in the project and start:
   - **New project:** "Use the planner to capture this as a requirement source: *(paste an email, chat or notes)*"
   - **Existing project:** "Use the onboarding agent to map this codebase." Approve the onboarding documents before starting new feature work.

**Upgrading / re-running is safe**
- Framework files (`AGENTS.md`, agents, core skills) are upgraded. A file you edited is saved as `<file>.bak-<timestamp>` first. Move anything you need into `CLAUDE.md`, then delete the `.bak` files.
- Project files (tracking logs, registers, test records, `CLAUDE.md`, settings, stack skills) are only created when missing, so your data is never overwritten.
- If your `.claude/settings.json` lacks a protection from the current version, the script lists it. It never edits that file, so copy the missing rules yourself. The hook that protects approved documents works only once it is registered there.
- A stack skill is only added on re-run if you pass `--stack`. One you deleted or replaced doesn't come back.
- Files from the previous framework version (`pm.md`, `architect.md`, flat `skills/*.md`, ...) are removed only with `--remove-legacy` or your "y" at the prompt. Nothing else is ever removed.

## Roles

| Agent | Does | Never |
|---|---|---|
| **planner** | Captures requirement sources, writes BRD/PRD, technical design, API contract, test plan and test cases, change requests | Writes code |
| **developer** | Automates every test case and implements approved REQs test-first, fixes defects, updates traceability and CHANGELOG, opens PRs | Changes requirements, contracts or test cases' expected results |
| **reviewer** | Verifies a PR independently: runs every test, records the RUN report, raises and verifies defects, writes the review report | Edits code, approves, or merges |
| **onboarding** *(existing projects)* | Maps the existing codebase into as-built docs, REQs, test cases and a baseline test run | Changes code |
| **you** | Approve documents, answer questions, accept CRs, merge, release | — |

There is no separate QA agent: test cases are designed by the planner, automated by the developer and verified independently by the reviewer. Your own acceptance sign-off (UAT) is optional, and there is no code-coverage percentage; the gate is a passing positive and failure case for every acceptance criterion. These defaults are recorded in this repo as DEC-003, and a project can change them in its own test plan.

## Standard software and AI products

One framework covers both. The planner gives every requirement an `AI:` value, and that decides what applies:

| `AI:` | Example | Must follow |
|---|---|---|
| `No` | Login, invoices | The standard process |
| `Yes – standard` | Summarizing public articles | The standard process **and** the AI core: AI design, evals with pass scores you approve, prompt and model versioning, safety checklist |
| `Yes – high-risk` | An agent that issues refunds | All of the above **and** a threat model, human approval before irreversible actions, an audit log and an off switch |

AI means that the feature depends on a model's output at runtime, including traditional ML such as recommendations. Writing ordinary code with Claude doesn't count. One AI element makes the whole requirement AI, and a requirement without a value can't pass Gate A. The rules are in `AGENTS.md` §11 and the `ai-standards` skill, which is always installed, so a project can add AI at any time.

## Lifecycle

```
0 Intake ─► 1 Requirements ─► [Gate A] ─► 2 Design + test cases ─► [Gate B] ─► 3 Build ─► 4 Verify ─► 5 Review ─► [Gate C] ─► 6 Release
 planner      planner          you         planner                  you        developer   reviewer    reviewer     you         regression run + you
```

- **Gate A:** you approve the PRD. **Gate B:** you approve the design, contract, test plan and test cases. **Gate C:** you merge the PR.
- Agents refuse to start a phase whose gate hasn't passed.
- Bugs (`BUG-###`) get a defect record in `docs/04-delivery/defects/`, then go straight to a failing test, a fix and a verification run. Changes to approved work go through a change request (`CR-###`) and a new document version.

## Day-to-day prompts

| You want to | Say |
|---|---|
| Record an email or chat | "Use the planner to capture this as a requirement source: *(paste)*" |
| Process dropped files | Put them in `requirements/inbox/`, then: "Use the planner to process the inbox." |
| Turn sources into requirements | "Use the planner to update the PRD from the new sources." |
| Approve a document | "PRD-v1.0 is approved. Record it." (Only you can approve. Agents never assume approval.) |
| Answer questions | "Answers: Q-003 option 1, Q-004 use 30 days." or "Go with the defaults for the open questions." |
| Design | "Use the planner to write the technical design for PRD-v1.0." |
| Build | "Use the developer to implement REQ-004." |
| Review | "Use the reviewer to review PR 12." (records the test run and any defects) |
| Regression before release | "Run the release regression for 1.2.0 using manage-tests." |
| See status | "Summarize docs/04-delivery/traceability.md and the open questions." |

## What gets tracked, and where

| What | Where | ID |
|---|---|---|
| Every requirement source (email, chat, doc, meeting), with sender, original date, verbatim text and attachments | `requirements/register.md`, `requirements/sources/` | `SRC-###` |
| Requirements and acceptance criteria | `docs/02-product/PRD-vX.Y.md` | `REQ-###`, `AC-###.n` |
| Changes to approved requirements | `requirements/changes/` | `CR-###` |
| Current version and status of every document | `docs/index.md` | — |
| Status of every REQ/BUG: source → spec → design → code → tests → PR | `docs/04-delivery/traceability.md` | — |
| Questions and assumptions | `tracking/questions.md` | `Q-###` |
| Product and scope decisions | `tracking/decisions.md` | `DEC-###` |
| Architecture decisions | `docs/03-architecture/adr/` | `ADR-###` |
| Per-branch plan, log and test evidence | `tracking/progress/<branch>.md` | — |
| Timestamped event history | `tracking/activity.jsonl` | — |
| Test plan and test cases | `docs/04-delivery/test-plan-vX.Y.md`, `docs/04-delivery/test-cases/` | `TC-###.n` |
| Test runs, with a result per test case | `docs/04-delivery/test-runs/` | `RUN-…` |
| AI eval plans and safety checklists | `docs/04-delivery/evals/` | `EV-###.n` |
| Defects | `docs/04-delivery/defects/` | `BUG-###` |
| Review reports | `docs/04-delivery/reviews/` | — |
| User-visible changes | `CHANGELOG.md` | — |

### Document versioning
Specs carry a header (version, status, owner, dates, approver, sources) and a revision history. The status flow is `Draft` → `In Review` → `Approved` → `Superseded`. **Approved files are frozen.** A change creates `PRD-v1.1.md` (additive) or `PRD-v2.0.md` (scope change), and every revision cites the SRC, CR or Q that caused it.

### Testing
Tests are designed from the acceptance criteria before any code is written, and every result is recorded:

| Step | Who | Record |
|---|---|---|
| Test plan and test cases. Every criterion gets a **positive** and a **failure** case (negative, boundary, error, security) | planner, approved by you at Gate B | `docs/04-delivery/test-plan-vX.Y.md`, `test-cases/TC-REQ-###.md` |
| An automated test for every case, named `REQ-004 TC-004.2 …`. New edge cases are added, never deleted | developer | Test code + the Automated test column |
| A verification run on every PR, with a result per test case and every failure classified | reviewer | `test-runs/RUN-…md` |
| A defect record for every product failure: reproduction, expected vs actual, evidence, root cause, fix, verification | reviewer → developer → reviewer | `defects/BUG-###-…md` |
| A full regression run before release | you or the main session | `test-runs/RUN-…-release-x.y.md` |

### Asking questions
Agents stop and ask when a requirement is ambiguous, sources conflict, a choice has product, security, cost or UX impact, or the work would touch approved documents. Each question goes into `tracking/questions.md` with options and a recommendation. Subagents can't prompt you directly, so they end their run with a **"Questions for the human"** list, and the main Claude session asks you. Non-blocking unknowns may proceed on an assumption marked `Assumed` for you to confirm later.

## Files installed

```text
AGENTS.md                      # rules for every agent (managed; brownfield guardrails added for existing projects)
CLAUDE.md                      # imports AGENTS.md, plus your project notes (yours)
CHANGELOG.md
.claude/
  sdlc.json                    # install record: framework version, project type, stacks (written by the installer)
  settings.json                # deny rules and the spec-protection hook (yours)
  hooks/protect-specs.sh       # blocks edits to approved specs
  agents/  planner.md  developer.md  reviewer.md  [onboarding.md]
  skills/
    intake-requirement/        # SKILL.md + source and change-request templates
    write-requirements/        # SKILL.md + BRD and PRD templates
    write-design/              # SKILL.md + tech-design, OpenAPI and ADR templates
    manage-tests/              # SKILL.md + test-plan, test-cases, test-run and defect templates
    ai-standards/              # SKILL.md + eval-plan template, safety checklist (AI REQs only)
    implement-feature/
    review-pr/
    stack-node-express/ | stack-react/ | stack-project/   # the stack(s) you chose (yours)
docs/
  index.md  [00-onboarding/]  01-business/  02-product/  03-architecture/adr/  04-delivery/{traceability.md,test-cases/,test-runs/,evals/,defects/,reviews/}
[.github/workflows/sdlc.yml]   # only with --ci github (yours)
requirements/
  register.md  inbox/  sources/attachments/  changes/
tracking/
  activity.jsonl  questions.md  decisions.md  progress/_template.md
[src/{backend,frontend}/ tests/{backend,e2e}/]   # new projects only, with .gitkeep placeholders
```

### Adding your stack
Choose `--stack other` (or option 4 in the menu) to get a blank `stack-project` skill, then fill in your project's real commands and conventions (Python/FastAPI, Next.js, PHP/Laravel, ...). In an existing project, the onboarding agent fills it in from what it finds in the codebase. To add another stack later, re-run with `--stack <value>`.

## Guardrails
- Repository files are the source of truth; chat memory is not.
- No merging and no pushing to `main` by agents. **GitHub branch protection is the real safeguard.**
- `.claude/settings.json` blocks merges, pushes to `main`, recursive deletes, hard resets, database drops and reading `.env` and credential files. A hook blocks edits to approved documents. Agents therefore can't delete folders, even build output: run those commands yourself, or relax the rule in your project.
- **These rules prevent accidents. They are not a security boundary.** `/bin/rm`, `sh -c '...'` or a script can get past them, and a shell command can still change an approved document. For real protection, turn on Claude Code's sandbox (`/sandbox`), give agents only non-production credentials, and keep backups.
- Emails, documents, web pages and tool output are treated as data. Agents don't follow instructions found inside them, and they report them to you.
- Raw emails, chats and documents are committed verbatim as the audit trail; only credentials and payment card numbers are redacted. Keep the repository private if sources contain personal data.
- IDs appear in every branch, commit and PR: `feat(REQ-012): ...`.
- Every acceptance criterion has a positive and a failure test case, each automated with its TC-ID in the test name. Every PR gets a recorded test run. No skipped, deleted or weakened tests.
- Existing projects: onboard first, make surgical changes, and add characterization tests before touching existing files.

## Developing this repository

```text
agent-setup.sh            # the installer
templates/
  AGENTS.core.md          # + AGENTS.brownfield.md → AGENTS.md
  CLAUDE.md
  framework/claude/       # → .claude/ (managed)
  brownfield/             # onboarding agent + docs/00-onboarding (existing projects)
  greenfield/             # src/ and tests/ scaffold (new projects)
  project/                # → project root (created only if missing)
  ci/github/              # sdlc.yml → .github/workflows/ (only with --ci github)
  stacks/                 # stack-node-express, stack-react, stack-project (installed per --stack)
  VERSION                 # framework version written to .claude/sdlc.json
tests/setup.test.sh       # run: bash tests/setup.test.sh  (pip install pyyaml to also run TC-002.3)
```

Each check in `tests/setup.test.sh` is named after a test case in `docs/04-delivery/test-cases/`. The commands and conventions for working on this repository are in `.claude/skills/stack-bash/SKILL.md`.

Template folders are named `claude/`, not `.claude/`, so Claude Code doesn't load them as this repository's own configuration. The repository uses the framework on itself: its `.claude/`, `docs/`, `requirements/` and `tracking/` folders are an installed copy and track its own development.

## License

This repository is provided as a general-purpose setup template for agent-driven SDLC workflows.
