# Build one slice

For the worker building it. Read `rules.md`, the plan, your slice in the notes, and the
project's instructions. Build this slice only.

## How to write it

Read these six short pstack principles first: `principle-laziness-protocol`,
`principle-subtract-before-you-add`, `principle-model-the-domain`,
`principle-boundary-discipline`, `principle-test-behavior-not-implementation`,
`principle-prove-it-works`.

- Follow the patterns already in the code. No new library, layer or test framework unless
  the plan says so.
- Trace the data all the way: input, checks, storage, reading back, display. Success means it
  was stored, not that a request returned.
- Handle what can really happen: a failed request, a double click, no access, an empty or very
  long value.
- Two saves can arrive at once, from two tabs or two people. Make both stick where the data is
  stored. A queue in the page only covers one tab.
- Check type, format and size where data enters the server, whatever the page already checks.
- Test what a user or caller can observe. A test that still passes when the feature is
  broken is worse than none.
- Comment only what the code can't say, such as an outside constraint. Never mention the plan
  or slice numbers.

The outcome and public contracts are fixed. File names and private signatures in the notes are
guesses. If the slice can't work as cut, stop and say why. Stop too if it touches sign-in,
permissions, money or stored data in a way the plan doesn't mention.

## The saved check

It says how to start this app, use it like a person, and see the result. Look for a
`verify-*` skill in the repo, then in `$A/verify/`. If there's one, use it. If a step no longer
matches the app, correct that step and run it once.

If there's none, follow pstack's `create-verification-skill` with two limits: save it in
`$A/verify/`, not the repo, and map only the feature you're building. Include how to run a
second copy on another port with its own test data. If the only copy that can run holds the user's
data, ask before writing to it. The check must have worked once before you save it. For a small
job, a short script and how to run it are enough.

## Finish

1. Run `/build-check`, plus any typecheck, lint or test command it didn't list. If it can't match a
   file to a test, run the full suite. If the repo has no checks, say so.
2. Use the saved check on this slice and keep the evidence in `RUN`.
3. Don't commit.
4. Return: what works now, how you proved it, files changed, test results, choices that
   mattered, and anything wrong with a later slice. Nothing else.
