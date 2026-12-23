# Plan

Write two files in `RUN`. The user reads one, and agents read the other.

## plan.md: one page, under 400 words

```markdown
# [Goal in one line, in the user's terms]

[One picture of the change: a before/after, a flow or a screen sketch.]

## What you'll be able to do
1. [Slice: one sentence about what a person can do afterwards]
   Proof: [what will be done in the real app, and what will be seen]

## Decisions for you
- [Choice, your recommendation, and what the other option costs. Leave this out if none.]
```

Add a "Not included" line only if the user might expect something that isn't there. For a
small job, write only the goal, the change and the proof. No file lists.

## notes.md: for agents

How to run the app, the files and patterns to follow with `path:line`, function signatures,
the test for each slice, the design choices with their reasons, and later the review findings.
Facts only. Check each one in the code.

## Slices

A slice is one useful outcome a person could use even if the later slices never happened. It
includes its own saving, checking, error handling and access rules. Start with the main
path from end to end. One slice is fine. Most features need no more than four.

Cut again if a slice is named after a layer ("the API", "the schema", "setup"), only proves
wiring, or needs a later slice to be safe. Build shared foundations inside the first slice
that needs them, at the size that slice needs.

## Review

Run the review for the job's size on `notes.md`, so its log stays off the user's page.
Give `/plan-eng-review` to a fresh worker and tell it not to widen the scope. When a new boundary
appears, it compares two designs. Run `/autoplan --ambition narrow` yourself: it starts its own
reviewers, and a worker can't. Skip its approval question, because the user approves once, after
the risk audit, but put its open decisions in `plan.md`. Then update both files and check that
`plan.md` is still one page and still true.

**Risk audit.** Have a model from another lab read the plan and the affected code, without
showing it the other findings. If autoplan's outside reviewer already read both in their current
form, that counts. Bring real risks to the user with the plan. If no other lab can run, say
so and wait for the user, even with `--auto`.
