---
name: tflow
description: Plan, build and check a change with pstack and Impeccable. Only run when explicitly invoked.
---

# $tflow

Take the request after `$tflow`. Run this in a subshell. If it fails, stop and pass on the fix.

```bash
(unset CDPATH; cd -P "$HOME/.agents/skills/tflow" && ../../setup doctor codex)
```

Read `run.md` in the **Stages** folder it printed and follow it, using the exact files it listed.
Don't open the other files there until `run.md` says to. Use native workers with fresh context.
The user starting tflow allows subagents, including Impeccable's.

**Another lab's review** means Claude Code. Use it only if
`env -u ANTHROPIC_API_KEY claude auth status` shows `claude.ai`. It can read files but not run
anything, so put the full diff in the brief. Save the brief outside the repo, then run this from the
repo. It can take ten minutes. It needs the network, so ask to run it outside the sandbox if that
blocks it.

```bash
env -u ANTHROPIC_API_KEY claude -p --tools Read,Grep,Glob --strict-mcp-config --no-session-persistence < <brief> > <answer>
```
