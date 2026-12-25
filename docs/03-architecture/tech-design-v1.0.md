---
doc_id: TECH-DESIGN
title: Technical Design — AI standards, guardrails and CI
version: 1.0
status: Approved
owner: Project owner
created: 2026-12-25
updated: 2026-12-25
approved_by: Project owner
approved_on: 2026-12-25
supersedes:
prd: PRD-v1.2
api_contract: none (the framework has no API)
sources: [PRD-v1.2, SRC-009, SRC-010]
---

# Technical Design — AI standards, guardrails and CI

## Revision history
| Version | Date | Author | Change | Reason |
|---|---|---|---|---|
| 1.0 | 2026-12-25 | main session (Claude) | Initial draft | PRD-v1.2, SRC-009 |
| 1.0 | 2026-12-25 | Project owner | Approved (Gate B) | SRC-010 |

## 1. Context and goals
Delivers REQ-010 to REQ-016 as framework version **2.2.0**, installed by `agent-setup.sh`. Constraints: Bash 3.2, no new runtime dependencies, no git or GitHub calls from the installer (DEC-004), and never overwriting files that belong to the user.

## 2. Overview
```mermaid
flowchart LR
  T[templates/] --> I[agent-setup.sh]
  I -->|always| F[AGENTS.md, agents, skills, ai-standards, spec hook]
  I -->|if missing| S[settings.json]
  I -->|only if chosen| C[.github/workflows/sdlc.yml]
  F --> R{REQ has AI?}
  R -->|No| P[Standard process]
  R -->|Yes| Q[Standard process + ai-standards]
```
The AI standards are **always installed**. A skill loads only when it is needed, so a project without AI carries almost no extra context. There is no "AI project" option in the installer: a project that adds AI later is already covered.

## 3. File changes
| File under `templates/` | Change | REQ |
|---|---|---|
| `AGENTS.core.md` | New sections: AI classification, untrusted content. Eval plans join the versioned specs. Added at the end of the core rules, so existing section numbers stay the same; the brownfield section stays §10 and the new ones are §11 and §12 | 010, 014 |
| `framework/claude/skills/ai-standards/` | **New skill:** `SKILL.md` (rules), `eval-plan-template.md`, `safety-checklist.md` (core, plus a high-risk section) | 011, 012, 013 |
| `framework/claude/hooks/protect-specs.sh` | **New hook** (ADR-001) | 015 |
| `project/claude/settings.json` | More deny rules, hook registration | 015 |
| `ci/github/sdlc.yml` | **New workflow** (ADR-002) | 016 |
| `write-requirements` + PRD template | `AI:` field, AI behavior block, Gate A check | 010, 011 |
| `write-design` + design template | AI section, including RAG | 011 |
| `manage-tests` + run template | Eval case rules and eval results table | 012 |
| `implement-feature`, `review-pr` | AI gate check, AI review section in the verdict | 010, 012, 013 |
| `intake-requirement` | Flag instructions embedded in a source | 014 |
| `planner`, `developer`, `reviewer`, `onboarding` agents | Name `ai-standards`; stop on undeclared AI; onboarding records gaps | 010 |
| `VERSION` | `2.2.0` | — |

Outside `templates/`: `agent-setup.sh`, `tests/setup.test.sh`, `README.md`, `CHANGELOG.md`, and `.github/workflows/tests.yml`, which runs this repository's suite on macOS (Bash 3.2) and Ubuntu.

**Where AI work is recorded in a project:** eval plans in `docs/04-delivery/evals/eval-plan-REQ-###-vX.Y.md`, completed safety checklists beside them as `safety-REQ-###.md`, eval results in the normal `RUN` reports. Prompts live where the stack skill says, `ai/prompts/` by default.

## 4. Installer changes (`agent-setup.sh`)
| # | Change | Why |
|---|---|---|
| 1 | New option `--ci github\|none`, validated before any file is touched | AC-016.2 |
| 2 | Asks "Add a GitHub workflow with tests and security scans?" when there is a terminal, no `--ci` and no recorded choice. Default is no. Without a terminal: `none` | Q-006 |
| 3 | Installs `sdlc.yml` only when missing, so a customized one is kept | REQ-007 |
| 4 | Records `"ci"` in `.claude/sdlc.json`; re-runs reuse it. `--ci none` later stops future installs but removes nothing | AC-009.5 |
| 5 | Compares the project's `settings.json` with the template and lists each missing deny rule and the hook. It never edits the file | AC-015.3 |
| 6 | Summary and next steps: CI starts when pushed and may use paid minutes; check branch protection; try sandboxing | AC-016.4, AC-015.4 |
| 7 | `--help` text and header comments cover the above | — |

The new skill and hook need **no** installer code: `install_tree` already copies everything in `templates/framework/`, upgrading with a backup.

**Upgrading from 2.1:** the existing `settings.json` is kept, so new protections are listed for the user to add and the hook stays inactive until then. REQs approved before the upgrade are not reopened. They get an `AI:` value in the next PRD version, or before any new work on them.

## 5. Guardrails
**Deny rules added to the template:**
- **Read:** `.env`, `.env.local`, `.env.development`, `.env.test`, `.env.staging` and `.env.production` at any depth; `*.pem`; `credentials.json`; `~/.aws/**`; `~/.ssh/**`. `.env.example` stays readable.
- **Bash:** `rm` with `-r`, `-R`, `-rf` or `-fr`; `git reset --hard`; `git clean -f`; `dropdb`; and any command containing `drop database`, `drop schema` or `drop table`, in lower or upper case.

**Side effect:** agents can't remove folders recursively, even build output, and a harmless search for "DROP TABLE" is blocked too. The human runs those commands, or edits the project's own settings.

**Spec hook:** runs before every `Edit` and `Write`, including those by subagents. For a file named `*-vX.Y.md` or `.yaml` whose status on disk is `Approved` or `Superseded`, it exits with code 2 and a message explaining the versioning rule. The one exception is an `Edit` that changes only `status: Approved` to `status: Superseded`. When recording an approval, agents change the status last.

**Limits, to be stated in the README:** Claude Code's documentation says that Bash rules are not a security boundary. `/bin/rm`, `sh -c '…'` and scripts can get past them, and a shell command can still change an approved spec. Sandboxing, credentials without production access and branch protection are the real safeguards. The sandbox is recommended, not switched on, because it can break builds that need network access.

## 6. REQ coverage
| REQ | Components |
|---|---|
| REQ-010 | AGENTS §11, PRD template, all agents, `implement-feature`, `review-pr` |
| REQ-011 | PRD and design templates, `ai-standards` |
| REQ-012 | Eval-plan template, `manage-tests`, run template, `review-pr` |
| REQ-013 | `ai-standards`, `safety-checklist.md`, `review-pr` |
| REQ-014 | AGENTS §12, `intake-requirement` |
| REQ-015 | `settings.json`, `protect-specs.sh`, installer change 5, README |
| REQ-016 | Both workflows, installer changes 1 to 4 and 6 |

**Classification of this repository:** its own REQs are `No`, because the installer's output doesn't depend on a model. How well agents follow the rules does depend on one, and PRD-v1.2 defers evals for that. The `AI:` field is added to this repository's PRD in its next version.

## 7. Errors
| Situation | Behavior |
|---|---|
| Invalid `--ci` | Exits non-zero before installing anything |
| Hook can't find a path or the file doesn't exist | Allows the action: a broken hook must not stop all work |
| CI finds no test command | The job fails with an instruction to fill it in. It never passes silently |
| AI REQ exists but no eval command | The eval job fails with an instruction |

## 8. Testing strategy
| Level | Covers |
|---|---|
| Scenario tests in `tests/setup.test.sh` | Installer options, records, upgrades, missing-protection list |
| Hook tests (sample JSON on stdin) | Every allow and block path of AC-015.2 |
| Text checks | Rules and template sections exist |
| Manual | Four live agent scenarios, live deny rules, workflows on GitHub |

## 9. Rollout
Build order: untrusted-content rule and guardrails, AI standards, CI, then installer, README and a re-install on this repository. All in one PR on `feature/REQ-010-ai-standards`. Rollback: re-run the 2.1.0 installer; user files are untouched by either version.

## 10. Decisions
| ADR | Decision | Status |
|---|---|---|
| [ADR-001](adr/ADR-001-spec-protection-hook.md) | Protect approved specs with a dependency-free Bash hook | Accepted |
| [ADR-002](adr/ADR-002-ci-scanners.md) | Gitleaks, OSV-Scanner and Semgrep CE in the CI template | Accepted |

## 11. Risks
| Risk | Mitigation |
|---|---|
| Text checks prove that rules exist, not that agents follow them | Four live scenarios; evals of the framework's agents are the next candidate |
| Upgraded projects don't add the listed protections | The installer lists them on every run until they are added |
| Scanner versions go stale | Pinned versions, verified during the build, with a comment on how to update |
