---
name: tflow
description: Plan, build and check a change with pstack and Impeccable. Only run when explicitly invoked.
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
Don't open the other files there until `run.md` says to. Start general-purpose agents as workers.

**Another lab's review** means Codex. Use it only if `codex login status` says ChatGPT. Save the
brief outside the repo, then run this from the repo in the background. It can take ten minutes.

```bash
env -u OPENAI_API_KEY -u CODEX_API_KEY codex exec -s read-only --ephemeral -o <answer> - < <brief>
```
