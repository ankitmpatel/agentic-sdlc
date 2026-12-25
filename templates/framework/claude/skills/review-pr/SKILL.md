---
name: review-pr
description: Independent verification of a pull request or branch — traceability of IDs, document versioning, scope, acceptance criteria to test mapping, running the tests, code quality and security, tracking files — producing a written review report with a verdict of Changes requested or Ready for human. Use whenever a PR or branch needs review.
---
# Review a PR

**Verify, don't trust.** Read the tests rather than their names. Run the commands rather than reading claimed results.

## 1. Gather
- The diff: `gh pr diff <n>` and `gh pr view <n>`, or `git diff main...<branch>` without `gh`
- The IDs referenced in the title, commits and body
- The governing documents for those IDs: PRD, design and contract versions, from `docs/index.md`
- The progress file and traceability rows for those IDs

## 2. Checklist
Record each item as ✅, ❌ (finding) or N/A.

**A. Traceability**
- The PR title and every commit reference a valid ID that exists in the PRD or traceability
- The traceability row has Code, Tests and PR filled in, and its status is `In Review`
- Every ID in the diff is covered by the PR, so no work is untracked

**B. Gates and scope**
- The REQ was `Ready` (or `Approved`) before work started (check `tracking/activity.jsonl`)
- The diff changes only what the REQ needs: no unrelated refactors, and no changes to approved docs or contracts
- Existing projects: the `AGENTS.md` §10 guardrails are followed (new files, characterization tests)

**C. Requirements and test-case coverage**
- Every acceptance criterion has at least one Positive and one failure test case (or a reasoned `N/A`) in `docs/04-delivery/test-cases/`
- Every `Auto` test case has an automated test that actually asserts its expected result. Read the test, don't trust its name.
- No test case was deleted, renumbered or weakened (check the diff of the test-case files)
- Implemented paths, fields, status codes and errors match the approved contract exactly
- Edge and error cases in the acceptance criteria are tested, not just the happy path

**D. Test run (run it yourself)**
- Run the stack skill's commands for unit, integration, E2E, lint and type-check, and execute the `Manual` test cases.
- Record the run as `docs/04-delivery/test-runs/RUN-…md`, with a result per test case (`manage-tests` §3).
- Classify every failure. Raise a `BUG` record for each product defect (`manage-tests` §4). Check the test plan's exit criteria.
- No skipped, weakened or deleted tests (search the diff for `skip`, `only`, `xit` and removed assertions)

**E. Code quality and security**
- Correctness, including null and empty input, concurrency and error paths
- Input validation, authorization checks, no secrets or personal data in code or logs, safe queries
- `data-testid` on interactive elements, plus labels and keyboard access
- Readable, consistent with existing patterns, no dead code

**F. Documents and versioning**
- Changed specs have a valid header, a revision row with a reason, and the correct version bump
- No `Approved` file was modified
- `docs/index.md` matches the files

**G. Tracking**
- The progress file has test evidence, the activity ledger has the events, and CHANGELOG has an `[Unreleased]` entry
- The questions raised are resolved or listed in the PR

**H. AI** (N/A when every REQ in the PR is `AI: No` and the diff adds no model)
- The classification is right: no undeclared AI in the diff, and high-risk triggers were not missed (`AGENTS.md` §11)
- The AI design section, eval plan and safety checklist are approved, and the code matches them
- The evals ran on this commit's model, prompt, retrieval, tools and settings. A stale or missing eval run means Changes requested
- Every threshold is met and none was lowered. Any judge model was checked against human scores
- Every row of the safety checklist has evidence you verified yourself. High-risk controls have tests
- No unversioned prompt, model or setting. Model output is validated, and permissions are enforced in code

## 3. Report
Write `docs/04-delivery/reviews/REV-<PR number or branch>-<YYYY-MM-DD>.md`:

```markdown
# Review — PR #<n> <title>
- Date: YYYY-MM-DD · Reviewer: reviewer (agent) · Commit: <sha>
- Items: REQ-…, governing docs: PRD-vX.Y, api-contract-vX.Y
- **Verdict: Changes requested | Ready for human**

## Test run
RUN-… — <n> pass · <n> fail · <n> skipped · exit criteria Met / Not met · defects: BUG-… or none

## Findings
| # | Severity | File:line | Finding | Suggested fix |
|---|---|---|---|---|

## Checklist
A ✅ · B ✅ · C ❌ (#1) · D ✅ · E ✅ · F N/A · G ✅ · H N/A
```

The verdict is **Changes requested** if there is any Blocker or Major finding, any open BUG from this run, the exit criteria are not met, any acceptance criterion lacks a real positive or failure test, or a mandatory AI item is missing or below its threshold. Otherwise it is **Ready for human**.

## 4. Publish
- With `gh`: `gh pr review <n> --request-changes --body-file <report>` for Changes requested, or `gh pr review <n> --comment --body-file <report>` for Ready for human. **Never `--approve`. Never merge.**
- Always commit the review report, the RUN report and any defect files to the PR branch (`test(REQ-…): RUN-… and review report`) and push, so the evidence lives in the repository.
- Log `review_done` with the verdict in `note`.
