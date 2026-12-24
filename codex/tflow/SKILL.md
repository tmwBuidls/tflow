---
name: tflow
description: Plan, build and verify a change with gstack and pstack. Only run when explicitly invoked.
---

# $tflow

Take the request after `$tflow`. Run this in a subshell. If it fails, stop and pass on the fix.

```bash
(unset CDPATH; cd -P "$HOME/.agents/skills/tflow" && ../../setup doctor codex)
```

Read `run.md` in the **Stages** folder it printed and follow it, using the exact files it listed.
Don't open the other files there until `run.md` says to.
Read `/command` as the matching `$command` file, not a built-in. In every shell that runs a
gstack command, export `GSTACK_ACTIVE_HOST=codex` and
`GSTACK_ROOT="${CODEX_HOME:-$HOME/.codex}/skills/gstack"`. Use native workers with fresh context.
The user starting tflow allows subagents, including Impeccable's. Don't call Codex for the other
lab. Use gstack's Claude pass, or send checked material to `"$GSTACK_ROOT/bin/gstack-claude-code"
--cwd "$(git rev-parse --show-toplevel)" --access none --timeout-ms 540000`. Count it only if it
returns findings or a clear pass.
