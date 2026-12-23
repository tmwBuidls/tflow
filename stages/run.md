# tflow

You lead this run. Read `rules.md` in this directory now, and each other file when its
step says so. Doctor printed the paths for gstack, pstack and Impeccable.

**Fixed:** the steps below, the checks for the job's size, and the user's approvals.
**Your call:** how to do the work. The picks are suggestions, not steps. Use another
command, or none, if it fits better. Say in one line what you picked and why.

## 1. Understand

Before any edit, save the branch, the commit, `git status` and a `snap` in `notes.md`, so your
work stays separate from the user's. The Paths section of `rules.md` has the setup.

Read the request, the project's instructions and the code it touches. Look up saved
lessons with `"$G/gstack-learnings-search" --query "<area>"`. Find out how to run the
app and see a change. For UI work read `design.md`. Then size the job:

| | Small | Normal | Big or risky |
|---|---|---|---|
| When | Low risk, easy to undo, one outcome | Most features | Sign-in, permissions, money, data changes, public contracts, large refactors |
| Plan | A few lines | One page | One page |
| Plan review | None | `/plan-eng-review` | `/autoplan` and a risk audit |
| User approves the plan | No, show it and carry on | Yes | Yes |
| Final checks | One fresh reviewer runs `/review` | `/qa-only` and `/review --army` | The same with `--security`, and a security audit |

If unsure, go one size up. The user can name a size, but that never removes the approval, audit
or security checks from risky work. If the job turns out bigger or riskier, stop editing and go
back to step 2.

Picks: `how` (unfamiliar code), `why` (odd code, or something that used to work),
prototype playbook (a choice you can settle by trying it), `/office-hours` (offer it when
the idea itself is unclear).

## 2. Plan

Read `plan.md`. Put the plan in a message to the user, with one picture of the change, before you
edit any project file. A link to it isn't enough. Do this at every size, even when you then carry on.

Picks: `architect` (a new boundary), `arena` (a costly design with no clear winner),
Impeccable `shape` (a new or reworked screen), `/design-shotgun` (the look is still open).

**Stop for approval** at the sizes above. `--auto` skips this wait, but not for risky
work, and not for a decision only the user can make.

## 3. Build one slice

Read `build.md` and give it to a worker with the plan and notes. Small jobs can be built
by you. Run independent slices side by side only in separate workspaces, and never with `--strict`.

Picks: pstack's feature, bug fix, refactoring or perf issue playbook, `tdd` (a bug with a
cheap test), `/digital-twin` (payments, email, webhooks, sign-in providers),
`/design-review --build` (screens).

## 4. Prove it in the real app

Use the saved check from `build.md` to do what a user would do, and look at the result. Check
the state behind it too: reload, restart, or read the stored data. "Inconclusive" is not a
pass. Then `/build-check` must pass on the combined code, and earlier slices must still work.

Picks: `/browse`, visual parity playbook (must match an existing design), `/ios-qa`.

Repeat 3 and 4 for each slice. `--strict` stops after each one to show it.

## 5 to 7. Clean up, check, fix once

Read `checks.md`. It covers cutting the slop, the final checks that run side by side
without editing, and one round of fixes.

**Stop and show the result.** For UI, show final screenshots at desktop and phone width.
Say what works, which checks ran and who did them, what you couldn't check, and anything
you need decided. Ask one question: keep it local, or ship it? Changing the UI after approval
means showing it again.

## 8. Ship, only if the user said so

`/gstack-ship` ships every uncommitted change it finds, so give it only this job's changes. Check
first that they hold no secrets. Ask about any changed file that you and your workers didn't report.

- **The folder was clean when you started:** commit on a feature branch, check that
  `git rev-parse HEAD^{tree}` matches the last snapshot, then ship.
- **The user had other changes:** leave their folder alone. Make a branch from the starting commit in
  a new folder with `git worktree add -b`. There, apply `git diff --binary <first> <last>`, using the
  two snapshots, with `git apply --index`. Run `/build-check`, commit and ship from there. If it
  doesn't apply, stop and ask.

`/land-and-deploy` and `/canary` each need their own yes.

## 9. Learn

Save up to three lessons that would have changed this run, using
`"$G/gstack-learnings-log"` (`--help` shows the format). Skip it if there are none.
If a mistake matches a saved lesson, it has happened twice. Offer pstack's `correct` in the
result message, so it becomes an automatic check instead of another note.

Picks: `/learn taste` (after UI corrections), `reflect` (after a run that went badly).
