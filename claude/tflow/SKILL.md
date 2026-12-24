---
name: tflow
description: Plan, build and verify a change with gstack and pstack. Only run when explicitly invoked.
argument-hint: "[--auto] <request, issue or spec>"
disable-model-invocation: true
---

# /tflow

Request: $ARGUMENTS

Run this in a subshell. If it fails, stop and pass on the fix.

```bash
(unset CDPATH; cd -P "$HOME/.claude/skills/tflow" && ../../setup doctor claude)
```

Read `run.md` in the **Stages** folder it printed and follow it, using the exact files it listed.
Don't open the other files there until `run.md` says to.
In every shell that runs a gstack command, export `GSTACK_ACTIVE_HOST=claude` and
`GSTACK_ROOT="$HOME/.claude/skills/gstack"`. Start general-purpose agents as workers.
gstack reaches the other lab through Codex. For that review, use its `gstack-outside-voice`
with `--runner codex-cli --gate review`.
