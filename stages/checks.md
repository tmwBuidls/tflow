# Clean up, check, fix once

## 5. Cut the slop

On a small job, do 1 and 2 yourself, and ask the final reviewer to list anything left.

1. Run pstack's `no-comments` on this change only. Keep reasons the code can't show, required
   API docs, licences and tool directives.
2. Have a fresh reviewer list code nobody asked for: unused options, single-use helpers and
   wrappers, guards for things that can't happen, duplicate logic, tests that prove nothing.
   Then remove what doesn't earn its place, inside this change only.
3. Run `/build-check` again. A full test suite, if there is one, must pass here.

Picks: `typescript-best-practices`, refactoring playbook.

## 6. Check without editing

Take a `snap`. It's in `rules.md`.

Start all of these from here, together, each with a fresh context. Tell each one it's read-only
and must report, not fix, commit or stash. Give them the plan, the saved check, and the contents
of new files, which plain `git diff` leaves out.

- **`/review`** on the full change. Normal and bigger jobs add `--army --simplification`. You start
  the specialists it names, because workers may not be able to. Its `Dispatching N specialists`
  line says who ran.
- **`/qa-only`** on what changed and what sits next to it (normal and bigger). Send its
  output to `RUN/qa`. Give it its own copy of the app.
- **New or reworked screens:** Impeccable `critique`, with its two separate assessments. Use the
  fixed list of findings and skip its closing question. Without Impeccable, use only the audit in
  `/design-review`, phases 1 to 6, and skip its clean-tree question. For a smaller UI change, such
  as one more field or setting, compare the before and after screenshots yourself and give them to
  the reviewer.
- **Big or risky:** `/review --security`, and a separate reviewer asked plainly: "Audit
  this change for security problems." Get another lab's review too.

If only one copy of the app can run, let the checks that need it take turns. Take the
snapshot again at the end. If it changed, the results don't count.

A tiny low-risk change, such as a typo, needs only `/review` and a look at the result.

Picks: `interrogate` or `/codex` (high risk, or reviewers disagree), `blast-radius` (a small
change with wide reach), `/benchmark`, `/devex-review` (APIs, CLIs, docs), Impeccable `harden`.

## 7. Fix once

1. Merge the findings into one list in the notes. Confirm each against the code or the running
   app. Drop the ones that are wrong or out of scope, with a reason.
2. Fix the rest in one round, worst first. For each bug, write a failing test first when the test
   is cheap. For UI, use Impeccable `polish` within the job's scope.
3. Run `/build-check` and the full test suite, redo the affected proof, and run `/review` on the
   fixes. Repeat another check only if a fix touched what it covers. On a small job, one recheck
   is the limit. New comments follow the rules in step 5.
4. If serious problems remain after a second round, stop and tell the user.
5. Take a last `snap`, so shipping can prove it sends the code you checked.
