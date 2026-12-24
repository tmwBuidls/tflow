# tflow

One command that takes a change from a one-page plan to checked, working software.
Works in Claude Code and Codex CLI. You only need one of them.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/flow-dark.svg">
  <img src="docs/flow-light.svg" alt="The tflow workflow. Four steps: size the job, plan it, build it, then have a fresh reviewer check it and fix what they find. You approve the plan and see the result before anything ships. Risky jobs always wait for your approval, and get a security audit after the build, plus another lab's review if one is available.">
</picture>

## Built on hardened skills

tflow doesn't replace good tools. It puts them in order and picks between them.

- **[pstack](https://github.com/cursor/plugins/tree/main/pstack)** guides the building: keep the change small, and prove it works. Its playbooks help with particular jobs, such as a slow page.
- **[Impeccable](https://impeccable.style)** guides and critiques the design when you build screens. It's optional.

We write our own skill only when something is missing, and it has to beat what already exists.

## Install

### Ask your agent

Paste this into Claude Code or Codex:

```text
Install tflow for this agent by following the "Do it yourself" steps in
https://github.com/tmwBuidls/tflow#do-it-yourself. Show me each command first.
```

### Do it yourself

You need macOS or Linux, [Git](https://git-scm.com) and a signed-in Claude Code or Codex CLI.

**1. Get pstack.** tflow reads it from this folder. It adds no commands to your agent.

```bash
git clone https://github.com/backnotprop/pstack ~/.local/share/tflow/pstack
```

**2. Install tflow.** Keep this folder, because your agent links to it.

```bash
git clone https://github.com/tmwBuidls/tflow ~/tflow
~/tflow/setup install claude    # or: ~/tflow/setup install codex
```

**3. Add Impeccable** if you build screens (optional):

```bash
npx impeccable install
```

**4. Restart your agent.** If a step fails, tflow tells you which command to run.

## Use it

In a project you trust, type `/tflow` in Claude Code or `$tflow` in Codex, then what you want:

```text
/tflow Let people share a note by link, and turn the link off again.
```

The job's size decides how much process you get. If the agent can't tell whether it's risky, it
treats it as risky.

| | Small | Normal | Risky |
|---|---|---|---|
| For example | Copy, a setting, a contained fix | Most features | Sign-in, permissions, money, migrations and bulk clean-ups |
| Shows you a plan and waits | No, builds it and shows you the result | Yes | Yes |
| Final checks | One fresh reviewer reads the change and tries to break the app | The same | The same, plus a security audit and, if you have one signed in, another lab's code review |

- **Name a size** in your request, such as "treat this as small", to change it. Risky work always
  keeps its approval and security checks.
- **`--auto`** skips the plan wait. Risky work, open decisions and shipping still stop.
- **Nothing is pushed, merged or deployed** without your yes.

Want more on one job? Ask for it, such as "use pstack's interrogate on the plan first". The agent can
also pick from a [short list of optional skills](stages/picks.md).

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

**Remove** tflow before you move or delete its folder. pstack and your settings are left alone:

```bash
~/tflow/setup uninstall claude
```

## Good to know

- **Second opinion:** sign in to both Claude Code and Codex with a subscription, and each can review
  the other's risky work. If no other lab can, tflow tells you before asking about shipping. It never
  uses a paid fallback.
- **Using your app:** tflow works with whatever browser tool your agent already has. It doesn't
  install one.
- **Models:** tflow uses your session's model. Name others in the request, or write preferences such
  as "Use high effort for reviews" in `~/.config/tflow/models.md`.
- **No Impeccable?** The reviewer compares the before and after screenshots instead.
- **Your own pstack copy:** set `TFLOW_PSTACK` to its full path.
- **Limits:** these are instructions for your agent, not a sandbox. Review commands and permissions
  as usual.

The whole flow is short enough to read. [One page](stages/run.md) covers small and normal jobs. The
others are only opened when needed: [risky work](stages/risky.md), [design](stages/design.md),
[optional skills](stages/picks.md) and [shipping](stages/ship.md). Run `bash tests/setup.sh` for the
installer tests.

## Credits

tflow stands on [pstack](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan
([@poteto](https://x.com/poteto)) with the [backnotprop mirror](https://github.com/backnotprop/pstack)
that also supports Codex, and [Impeccable](https://github.com/pbakaus/impeccable) by Paul Bakaus. Up
to v0.2.0 it also ran on [gstack](https://github.com/garrytan/gstack) by Garry Tan, which shaped the
flow. The prompts also draw on [Show Me](https://www.humanlayer.com/blog/show-me-skill) for visual
plans and [i-have-adhd](https://github.com/ayghri/i-have-adhd) for short replies. Each keeps its own
licence. tflow is [MIT](LICENSE).
