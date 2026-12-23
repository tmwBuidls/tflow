# tflow

One command that takes a change from a one-page plan to checked, working software.
Works in Claude Code and Codex CLI. You only need one of them.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/flow-dark.svg">
  <img src="docs/flow-light.svg" alt="The tflow workflow. Nine steps: understand, plan, build one slice, prove it in the real app, cut the slop, check, fix once, ship and learn. You approve the plan and see the result before anything ships.">
</picture>

## Built on hardened skills

tflow doesn't replace good tools. It puts them in order and picks between them.

- **[gstack](https://github.com/garrytan/gstack)** plans, tests, reviews and ships.
- **[pstack](https://github.com/cursor/plugins/tree/main/pstack)** guides the building, the proof and the clean-up.
- **[Impeccable](https://impeccable.style)** shapes, critiques and polishes the design. It's optional.

We write our own skill only when something is missing, and it has to beat what already exists.

## Install

### Ask your agent

Paste this into Claude Code or Codex:

```text
Install tflow for this agent by following the "Do it yourself" steps in
https://github.com/tmwBuidls/tflow#do-it-yourself. Show me each command first.
```

### Do it yourself

You need macOS or Linux, [Git](https://git-scm.com), [Bun](https://bun.sh) and a signed-in
Claude Code or Codex CLI.

**1. Install gstack** `1.113.1.0` or newer. Skip the clone if you already have it.

Claude Code:

```bash
git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack
~/.claude/skills/gstack/setup
```

Codex:

```bash
git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/gstack
~/gstack/setup --host codex --add-include browse,build-check,design-review,plan-eng-review,qa-only
```

**2. Get pstack.** tflow reads it from this folder. It adds no commands to your agent.

```bash
git clone https://github.com/backnotprop/pstack ~/.local/share/tflow/pstack
```

**3. Install tflow.** Keep this folder, because your agent links to it.

```bash
git clone https://github.com/tmwBuidls/tflow ~/tflow
~/tflow/setup install claude    # or: ~/tflow/setup install codex
```

**4. Add Impeccable** if you build screens (optional):

```bash
npx impeccable install
```

**5. Restart your agent.** If a step fails, tflow tells you which command to run.

## Use it

In a project you trust, type `/tflow` in Claude Code or `$tflow` in Codex, then what you want:

```text
/tflow Let people share a note by link, and turn the link off again.
```

The job's size decides how much process you get. If the agent isn't sure, it goes one size up.

| | Small | Normal | Big or risky |
|---|---|---|---|
| For example | Copy, a setting, a contained fix | Most features | Sign-in, permissions, money, data changes |
| Plan review | None | `/plan-eng-review` | `/autoplan` and a risk audit by another lab |
| Waits for your approval | No, shows the plan and carries on | Yes | Yes |
| Final checks | `/review` by a fresh agent | `/qa-only` and `/review --army` | The same, plus security checks |

- **Name a size** in your request, such as "treat this as small", to change it. Risky work always
  keeps its approval and security checks.
- **`--auto`** skips the plan wait. Risky work, open decisions and shipping still stop.
- **`--strict`** also stops after each slice to show it.
- **Nothing is pushed, merged or deployed** without your yes.

Plans, evidence and the saved app check live in gstack's state folder under
`~/.gstack/projects/<project>/`, not in your repo. Your gstack sync settings apply to them.

## Check, update or remove

Use `codex` in place of `claude` for Codex.

**Check** that everything is in place. This changes nothing:

```bash
~/tflow/setup doctor claude
```

**Update**, then restart your agent. tflow never updates itself:

```bash
git -C ~/tflow pull
git -C ~/.local/share/tflow/pstack pull
~/tflow/setup doctor claude
```

**Remove** tflow before you move or delete its folder. gstack, pstack, your settings and past plans
are left alone:

```bash
~/tflow/setup uninstall claude
```

## Good to know

- **Second opinion:** sign in to both Claude Code and Codex, and turn on gstack's outside reviews.
  If no other lab can check risky work, tflow stops and asks you. It never asks for a paid fallback.
- **Models:** tflow uses your session's model. Name others in the request, or write preferences such
  as "Use high effort for reviews" in `~/.config/tflow/models.md`.
- **No Impeccable?** tflow uses gstack's `/design-review` for the design check.
- **Your own pstack copy:** set `TFLOW_PSTACK` to its full path.
- **Limits:** these are instructions for your agent, not a sandbox. Review commands and permissions
  as usual.

The whole flow is short enough to read: [the steps](stages/run.md), [rules](stages/rules.md),
[planning](stages/plan.md), [building](stages/build.md), [checks](stages/checks.md) and
[design](stages/design.md). Run `bash tests/setup.sh` for the installer tests.

## Credits

tflow stands on [gstack](https://github.com/garrytan/gstack) by Garry Tan,
[pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan
([@poteto](https://x.com/poteto)) with the [backnotprop mirror](https://github.com/backnotprop/pstack)
that also supports Codex, and [Impeccable](https://github.com/pbakaus/impeccable) by Paul Bakaus. The
prompts also draw on [Show Me](https://www.humanlayer.com/blog/show-me-skill) for visual plans and
[i-have-adhd](https://github.com/ayghri/i-have-adhd) for short replies. Each keeps its own licence.
tflow is [MIT](LICENSE).
