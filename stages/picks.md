# Skills for particular jobs

All optional. Use one when it fits better than doing the work directly, and say which in one line.

| When | Pick |
|---|---|
| The idea is unclear | `/office-hours` |
| You don't know this code, or it looks odd | `how`, `why` |
| A choice you could settle by trying it | prototype playbook |
| A new boundary, or a design you aren't sure of | `architect`, `/plan-eng-review` |
| A plan you want checked before the yes | `/autoplan`. Add `--full --max-rounds 1` if the user asks for several reviewers |
| A costly design with no clear winner | `arena` |
| A bug with a cheap test | `tdd`, bug fix playbook |
| Moving code without changing what it does | refactoring playbook |
| Something is slow | perf issue playbook, `/benchmark` |
| Payments, email, webhooks or a sign-in provider | `/digital-twin` |
| A new screen, or the look is still open | Impeccable `shape`, `/design-shotgun` |
| It must match an existing design | visual parity playbook |
| An iPhone app | `/ios-qa` |
| A small change with wide reach | `blast-radius` |
| A large change, or one that crosses many files | `/review` |
| Many screens or flows to try | `/qa-only` |
| An API, a CLI or docs | `/devex-review` |
| Reviewers disagree | `interrogate`, `/codex` |
| An app you'll come back to often | `create-verification-skill` |
| The same mistake for a second time | `correct` |
| The user corrected the design | `/learn taste` |

**Where they are.** Names with a slash are gstack's: use the file doctor printed, or its folder
pattern, never a built-in or repo command with the same name. The rest are pstack's, at
`skills/<name>/SKILL.md` in the pstack folder. Playbooks are in `skills/poteto-mode/playbooks/`.
Skip any step that opens a PR, commits, chooses models, widens the scope or carries on without
approval. If one is missing, pick another way.
