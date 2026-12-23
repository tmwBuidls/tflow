---
name: tflow
description: Plan, implement and verify a change with gstack. Only run when explicitly invoked.
---

# $tflow

Take the request after `$tflow`. Run this preflight in a subshell. On failure,
stop and relay the fix.

```bash
(unset CDPATH; cd -P "$HOME/.agents/skills/tflow" && ../../setup doctor codex)
```

Read `run.md` from the absolute **Stages** directory printed above and follow it.
Translate `/skill` to the corresponding `$skill` using the printed file, not a
host built-in. For gstack commands in every shell export `GSTACK_ACTIVE_HOST=codex`
and `GSTACK_ROOT="${CODEX_HOME:-$HOME/.codex}/skills/gstack"`.
Use native workers with fresh context if available. Don't recursively call Codex
for outside review. Use gstack's Claude pass when enabled. If missing on a full
review or risk audit, and authorized, pipe screened material and the review
request to `"$GSTACK_ROOT/bin/gstack-claude-code" --cwd "$(git rev-parse --show-toplevel)" --access none --timeout-ms 540000`.
Only count a successful result with actual findings or an explicit clean verdict.
