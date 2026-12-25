# AI safety checklist — REQ-000 <requirement title>

- **Classification:** Yes – standard | Yes – high-risk
- **Design:** tech-design-vX.Y §14 · **Eval plan:** eval-plan-REQ-000-vX.Y
- **Updated:** YYYY-MM-DD by <role>

Copy to `docs/04-delivery/evals/safety-REQ-###.md`. The planner fills in the control, the developer the evidence, the reviewer the status. Evidence and Status can't be blank at review: link a test, eval case or file, or write `N/A — <reason>` approved by the human. Status: `Met` · `Not met` · `N/A`.

## Core: every AI REQ
| # | Risk | Question | Control | Evidence | Status |
|---|---|---|---|---|---|
| 1 | Prompt injection | Can text from users, documents, web pages or tools change what the AI does? | | | |
| 2 | Sensitive data disclosure | Can it reveal personal data, secrets, its instructions or another user's content, in replies, logs or to the provider? | | | |
| 3 | Unsafe output handling | Is output validated or escaped before it reaches a database, shell, browser or other system? | | | |
| 4 | Harmful or false output | What happens when it is wrong, invents facts or produces harmful content? Does the user know it is AI? | | | |
| 5 | Abuse and runaway cost | Are there limits per user, on tokens, loops, retries and spend? | | | |
| 6 | Supplier and model risk | What if the provider changes, retires or loses the model? Are its data-use terms acceptable? | | | |

## High-risk controls
Only for `Yes – high-risk`. Delete this section for standard AI.

| # | Control | Requirement | Evidence | Status |
|---|---|---|---|---|
| 7 | Threat model | Written: assets, who could attack, how, and which control stops it | | |
| 8 | Human approval | A person confirms before any irreversible action, enforced in code | | |
| 9 | Audit log | Who asked, what the AI decided, which tools ran, who approved, without secrets | | |
| 10 | Off switch | Can be turned off without a deployment; who may do it; tested | | |
