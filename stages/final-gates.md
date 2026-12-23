# Final gates — every path, including oneshot, auto and re-entry

Workers can recommend decisions, never grant approval. These rules override skill defaults.

At entry, record the base, HEAD and existing workspace changes. Isolate unrelated work;
never publish or send it for review. Before any outside call, check the inputs and
accessible workspace for sensitive material. Use only screened task context in a clean
workspace; block that pass and disclose the gap if safe isolation isn't possible.

Before a repo's first commit, record `HEAD: unborn` and the symbolic branch.
Use `git hash-object -t tree /dev/null` as the empty-tree base ID. In all
artifacts substitute those facts for missing commit IDs. Capture the starting
index, working files and non-ignored new files separately; compare the task
against that snapshot, not just the index. For a new project review every
in-scope file. If a gstack helper requires a commit, report it as unavailable,
run the repo checks and demos directly and apply gstack's review checklist to
the full change. Do not invent a commit, a remote or a green receipt.

Pass the current outline and matching test plan explicitly to QA, review and approved
shipping, including on oneshot and resume.

Judge **minor** from the actual change, not the flag or file count. It must be small,
reversible, low-risk and easy to verify, like a typo or a bounded local fix. Exclude new
surfaces, security or permission changes, data migrations, money, published contract
changes and unresolved risk. If uncertain, use the full path. Reassess after fixes.
If a change is no longer minor, complete full-branch QA, full review and every newly
applicable check before continuing. Targeted results alone no longer suffice.

1. **QA the outcome.**
   Without a plan, use the slice demos and changed behavior. Exercise the actual surface:
   browser for web, functional probes for CLI, API or worker. For minor changes, target
   QA at the changed behavior, its nearest regression risk and all planned checks. A minor
   UI fix still needs rendered QA, design review and sign-off. Otherwise use standard QA,
   `--exhaustive` for risky or user-facing changes (this widens the fix tier, not the scope).
   Report evidence and pass/fail/blocked per check, including missing tools and fallbacks.
2. **Independent comment check.** After QA and any design fixes, before final review,
   check only comments added or changed by this task, including tests and new files.
   Skip if there are none. Use a fresh reviewer who didn't write the code; findings
   only, no edits. Flag narration, plan references, commented-out code and restated
   names or types. Suggest a clearer name where it removes the need for explanation.
   Preserve non-obvious reasons and constraints, required API docs, licences and tool
   directives. If in doubt, keep it. The lead applies only justified in-scope fixes
   and reruns affected checks. If delegation is unavailable, apply the checklist
   inline and disclose the lack of independent coverage.
3. **Review the final diff before completion or opening a PR.** Always run gstack review
   against the target base, including all staged, unstaged and new files in scope. Use
   a lighter inline review for minor changes. Keep gstack's automatic passes but don't
   dispatch an extra outside review for a minor change. For anything else pass `--army`:
   plain `/review` starts no specialists at any diff size. Report which ones its
   `Dispatching N specialists` line names; a small diff can select none. Their diff commands skip
   untracked files, so give them the contents of any new ones. If the reviewer
   can't start the agents `--army` needs, including its edge-case audit, the lead starts
   them under the same isolation rule and keeps the different-lab reviewer. For auth, permissions,
   data exposure or untrusted input request
   `--security` and verify the security specialist actually ran; if unavailable, explicitly
   apply its checklist to the changed flows and report the fallback. Reconcile findings
   with the code. Record outside reviewers and gaps; missing coverage is not a pass.
4. **Recheck changes.** After fixes or other material edits (including during ship), rerun
   affected tests and QA, UI design review where applicable, the comment check for
   newly added or revised comments, then gstack review on the resulting diff.
   Run the final repo gate: typecheck, lint, and the full test suite, where the
   repo has them, if anything changed since they last passed. Stop on unresolved blockers or missing required
   checks; don't skip a gate because a tool is missing.
5. **UI sign-off.** Even for minor UI edits, show the final rendered result and wait
   for explicit approval. A UI change invalidates previous visual approval.
   Source inspection is not sign-off.

## Local finish or ship

**Ship only with explicit user approval for this change.** An explicit request to open
a PR for this scope counts; do not ask twice. Visual approval, plan approval and auto
mode do not authorize ship. Without ship approval, finish minor work locally without
asking for another review or prompting to ship. For other work, stop for ship approval
unless the request was local only. No automatic merge, queue, release or deployment;
those require separate explicit approval and are outside this pipeline.

Before review dispatch, record the base and HEAD IDs and a content fingerprint of the
proposed tree (including uncommitted and new files). Discard results if these change
during review. Bind results and approvals to this snapshot. Compare on resume,
before invoking ship and before push. If changed, pause, reconcile the delta, repeat
affected gates including final review and renew approval for changed scope or UI.
Before publication, verify the exact commit to push contains the entire reviewed
tree, including new files. Screen every outgoing commit for secrets, even content later
deleted. Block on any exposure or mismatch; working-tree checks alone don't count.
