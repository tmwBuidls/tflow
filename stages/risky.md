# Risky work

This adds to steps 2, 3 and 4 of `run.md`. A named size or `--auto` never skips it.

## Plan

In the plan, also say what can't be undone, who could lose or see something if this goes wrong, and
every choice about money, access or data. Name the other lab's model that will read the code. Always
wait for a yes. Until then a small experiment is fine, but don't build the change, here or in a
copy.

## Build

Read three more pstack principles first: `principle-model-the-domain`,
`principle-boundary-discipline` and `principle-test-behavior-not-implementation`.

If the change turns out to touch sign-in, permissions, money or stored data in a way the plan didn't
mention, stop and ask.

## Check

Start two more reviewers alongside the one in `run.md`. Give them the same brief, and don't show any
of them the others' findings:

- **Another lab's model**, to review the code. That means a different company's model, run as
  `SKILL.md` describes. Check first that the brief holds no secrets or personal data, and tell it
  to leave files such as `.env` alone. Count it only if it returns findings or a clear pass. Never
  use a paid fallback.
- **A security reviewer**, asked plainly: "Audit this change for security problems."

Merge the findings into one list, then carry on as `run.md` says. In the result, name the models
that checked the change. If no other lab could run, say so before asking about shipping.
