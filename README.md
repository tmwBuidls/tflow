# tflow

One command to take a change from a visual plan to working software. **tflow
orders the work; [gstack](https://github.com/garrytan/gstack) runs the checks.**
Use Claude Code or Codex CLI. You don't need both.

## Install

Start with macOS or Linux, Bash, Git, Bun and a signed-in coding agent. Use a
global [gstack installation](https://github.com/garrytan/gstack/blob/main/docs/install.md)
for that same host (minimum tested version **1.113.1.0**). From its checkout,
run the line for your agent. `--add-include` keeps your existing packs.

```bash
./setup --host claude --add-include browse,build-check,design-review,design-shotgun
./setup --host codex --add-include browse,build-check,design-review,design-shotgun
```

Unpack the tflow archive (`tar -xzf tflow-0.1.0.tar.gz`) or clone this repo.
Open the **tflow** folder (`cd tflow`) and run one line:

```bash
./setup install claude
./setup install codex
```

Restart your agent in a trusted project. Try one of these prompts:

```text
/tflow Fix the stock display so zero is shown as 0, not unknown. Add a regression test.
$tflow Fix the stock display so zero is shown as 0, not unknown. Add a regression test.
```

Expect a visual plan first. After approval the agent builds one useful outcome
at a time, runs the project's checks, demonstrates it, then does QA and final
review. UI changes require rendered approval. Publishing requires separate
authorization; tflow never merges or deploys.

| Option | What changes |
|---|---|
| `--oneshot` | Short plan for a bounded change. Same tests and review. |
| `--auto` | Skip the routine plan wait, not risk, UI or ship decisions. |
| `--strict` | Also wait after each verified slice. Last mode wins. |
| `--design` / `--no-design` | Use a separate design note or keep decisions in the outline. |

Use a phase name alone (`research`, `design`, `outline`, `implement`) to resume
matching work. Plans and evidence live under gstack's state root in
`projects/<slug>/`, subject to your existing gstack sync settings. Allow the
project's artifact directory if your sandbox needs it; don't disable the sandbox.

## Check, update or remove

Use `claude` instead of `codex` below for Claude Code.

```bash
./setup doctor codex
./setup uninstall codex
```

`doctor` is read-only. It checks dependencies and reports whether the link
exists; it doesn't verify login or run a model. Exit 0 means success, 1 a
failed check or filesystem operation, 2 incorrect usage. For missing skills,
run the suggested command **in gstack**, then repeat the check **in tflow**.
If a path conflicts, inspect it first. Move it only if you own it. No `sudo`.

| Host | Required gstack runtime | Only link tflow adds |
|---|---|---|
| Claude Code | `~/.claude/skills/gstack` | `~/.claude/skills/tflow` |
| Codex | `${CODEX_HOME:-~/.codex}/skills/gstack` | `~/.agents/skills/tflow` |

Keep the checkout in place. Updates are manual: review the changes, switch
to the desired release in your checkout, rerun `doctor` and restart the agent.
No automatic pull. Uninstall before moving or deleting the checkout. Uninstall
only removes this checkout's matching link, even if gstack is gone. Settings,
gstack itself, model preferences and past evidence are left alone.

## Optional tools

- **Second opinion:** sign in to both CLIs and enable gstack's outside reviews
  for cross-lab coverage. Missing coverage is reported. Risky auto runs stop
  without another lab. No paid fallback is requested.
- **Models:** use your session defaults, override them in the request or write
  preferences such as “Use the session model at high effort for QA” in
  `~/.config/tflow/models.md`. Setup doesn't create or edit this file.
- **UI:** [Impeccable](https://impeccable.style/docs/) is optional. Without it,
  use the existing design system, gstack and rendered checks. Its detector
  engine and the skill are separate. Browser QA needs gstack's browser setup.

## How it works

Two small host entry points share [one flow](stages/run.md), [slice rules](stages/01-outline.md)
and [final gates](stages/final-gates.md). These are instructions for your agent,
not an enforcement sandbox. Review commands and permissions as usual.
Run `bash tests/setup.sh` for the isolated installer tests.

## Credits

Built around [gstack](https://github.com/garrytan/gstack). The prompts draw on
[Show Me](https://www.humanlayer.com/blog/show-me-skill) for visual planning,
[i-have-adhd](https://github.com/ayghri/i-have-adhd) for concise communication,
and [pstack](https://github.com/cursor/plugins/tree/main/pstack/skills/no-comments)
for independent comment checks. None of those three needs installing.
Third-party tools retain their own licenses. [MIT](LICENSE).
