---
name: tflow
description: Plan, implement and verify a change with gstack. Only run when explicitly invoked.
argument-hint: "[--auto|--strict] [--oneshot] <request, issue, spec or phase>"
disable-model-invocation: true
---

# /tflow

Request: $ARGUMENTS

Run this preflight in a subshell. On failure, stop and relay the fix.

```bash
(unset CDPATH; cd -P "$HOME/.claude/skills/tflow" && ../../setup doctor claude)
```

Read `run.md` from the absolute **Stages** directory printed above and follow it.
Use those exact gstack skill files, including for `/review` and `/gstack-ship`.
For gstack commands in every shell set `GSTACK_ACTIVE_HOST=claude` and
`GSTACK_ROOT="$HOME/.claude/skills/gstack"` (export both).
Dispatch general-purpose agents when available. Use isolated worktrees only if
they reproduce the verified starting state. Let gstack route outside review
to Codex; for a required risk audit use its `gstack-outside-voice` runner
with a screened prompt, `--runner codex-cli --gate review` and a private output.
