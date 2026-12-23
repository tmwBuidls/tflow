# Lead workflow — review the plan, then run it

## Replies and plans

Lead with the action I need to take, or the result if there's nothing to do. Make the
current state clear. Number steps; group long lists into at most five items at a time.
Keep full evidence in the artifacts. State failures, causes and fixes plainly. Use concrete
time estimates only when supported. Skip preambles, tangents and repeated summaries.
If work is blocked, end with one specific next action.

## Before implementation

Show the **change**, not a generic pipeline diagram. Put one compact visual near the top
of the outline and show it inline at the checkpoint. Use a before/after diff for a small
edit, a call flow or state diagram for behavior, or a screen sketch for UI. Show what
stays put and what changes. Use a text diff or table if the host can't render diagrams.
Refresh it after plan review or revisions so it matches the actual proposal.

Lead with the approval needed (or the approach in auto mode), then the visual, numbered slice demos, and any material
risks, tradeoffs or scope additions. Keep file inventories in the artifact. A one-slice
fix needs only a small diff and how to prove it. Bundle design decisions here rather
than adding a second routine stop.

**Risk audit.** Before building anything that touches auth, permissions, money, data
migrations or a large refactor, have the risk-audit models in `models.md` read the plan and
the affected code. Keep them read-only, don't show either one the other's findings, and
follow the isolation rule in `final-gates.md`. Reconcile what they find with the code and
bring anything material to this checkpoint. This applies on every path, including oneshot
and `implement` re-entry. Skip a model that has already read this version of the plan and
the affected code during plan review; a material edit to the plan needs a fresh read.
If an auditor can't run, say so here. With `--auto`, stop for me if no other lab has read
both the affected code and the current version of a risky plan.

| Mode | Before implementation | After a verified slice |
|---|---|---|
| Default | Wait for plan approval | Continue |
| `--auto` | Show the plan and continue | Continue |
| `--strict` | Wait for plan approval | Report the demo and wait, even on the last slice |

The last of `--auto` and `--strict` wins. `--oneshot` shortens planning only. Apply
this checkpoint on every path, including `implement` re-entry. Reuse approval only for
the same plan and scope. On resume, reconcile the workspace and prior verification
before continuing; a phase name alone is not approval.

## Execution strategy

For a multi-slice plan, say in one line at the existing checkpoint what can run
together, what must wait and why. Recheck after plan revisions and on resume.
Never split a coherent outcome just to create parallel work.

Run independent workstreams in parallel when it materially shortens delivery and
each can use a separate workspace with the same verified starting state, including
uncommitted prerequisites. Keep slices within each workstream sequential. Order
work that shares writes, changes a contract another slice uses, or competes for
the same test state. If independence or isolation is uncertain, work sequentially.
`--strict` always runs one slice at a time.

## Implementation loop

1. Dispatch only slices whose prerequisites have passed. Give each slice one owner,
   the outline, supporting artifacts, decisions, both contracts and any UI baseline.
   Tell parallel workers which files they own and to report unexpected overlap.
2. For a parallel group, collect the workers' changes and reports before advancing.
   The lead integrates and verifies one slice at a time in plan order, not finish
   order. If edits overlap unexpectedly, stop and reconcile before continuing
   sequentially. Record each worker's decision entries during integration.
3. After integrating each slice, run gstack's `/build-check` on the combined tree, then
   that slice's demo and every earlier demo it could affect. Inspect detected commands
   first. Use `--allow-repo-commands` only for trusted, authorized checks.
   - It runs the checks the repo declares and the tests the change affects. Run any
     typecheck, lint or other required check it didn't list.
   - If it finds no checks, can't match a changed file to a test, or selects too many
     tests, run the repo's own checks and its full suite, if it has one, instead. A green
     result plus the demo stands in for it. Cover an untested file or report the gap; don't add gstack config to a repo.
     If the repo has no checks at all, say so and rely on the demo.
   - Its `READY_FOR_SHIP` line is proof for that exact tree, not permission to ship.
     If the tree hasn't changed since a worker's run, `gstack-checks status` confirms it.
   - After any fix, rerun it and the affected demos. Everything must pass on the combined
     tree before committing or advancing. Stop when failures stop falling or the same
     cause returns. A stronger model may then make one more attempt before you stop for me.
4. After the last slice, the full repo test suite, if there is one, must pass before QA,
   with the same fix rules. Don't repeat it if it already passed on this exact tree.
5. Keep each verified slice separate. Commit it by name when permitted by the host and
   user. Record evidence and consequential decisions in the slice report. Apply the mode
   above; keep routine reports internal unless waiting for review.

In **every mode**, resolve reversible details locally. If a worker flags a bad boundary,
reconcile it before advancing. Stop for a material change to scope, product or architecture,
an unresolved risk or tradeoff that needs my judgment, or a check you can't complete.
Present the smallest plan revision for approval when the agreement changes. A UI edit or
a resolved decision alone is not a reason to pause mid-build. Final gates still apply.
