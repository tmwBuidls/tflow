#!/usr/bin/env bash
set -euo pipefail
unset CDPATH CODEX_HOME CLAUDE_CONFIG_DIR TFLOW_PSTACK
root=$(cd -P "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
tmp=$(cd -P "$tmp" && pwd)
trap 'rm -rf "$tmp"' EXIT
trap 'echo "Failure at line $LINENO" >&2' ERR
bad() { echo "Failure at line ${BASH_LINENO[0]}" >&2; exit 1; }
mkdir "$tmp/checkout with spaces" "$tmp/project"
cp -R "$root"/{setup,claude,codex,stages} "$tmp/checkout with spaces/"
setup="$tmp/checkout with spaces/setup"
cd "$tmp/project"
export GSTACK_ROOT="$PWD/.claude/skills/gstack"
mkdir -p "$GSTACK_ROOT/bin"
printf '#!/bin/sh\ntouch "%s/executed"\n' "$tmp" >"$GSTACK_ROOT/bin/gstack-paths"
chmod +x "$GSTACK_ROOT/bin/gstack-paths"

expect() {
  local wanted=$1 status=0
  shift
  "$setup" "$@" >"$tmp/out" 2>"$tmp/err" || status=$?
  if [[ $status != "$wanted" ]]; then
    printf 'Expected %s, got %s for %s\n' "$wanted" "$status" "$*" >&2
    head "$tmp/err" >&2
    exit 1
  fi
  if (( status )); then [[ -s $tmp/err ]] || bad; fi
}

skill_dir() {
  dir="$skills/gstack-$name"
  if [[ $host == claude && $name != ship ]]; then dir="$skills/$name"; fi
  if [[ $host == claude && $name == qa-only ]]; then dir="$runtime/$name"; fi
}

refused() {
  expect 1 doctor "$host"
  grep -Fq "$1" "$tmp/err" || bad
}

export HOME="$tmp/empty"
expect 2
expect 2 install unknown
expect 2 reinstall claude
expect 2 install codex extra
for host in claude codex; do
  export HOME="$tmp/$host home"
  if [[ $host == claude ]]; then
    skills="$HOME/.claude/skills"
    dest="$skills/tflow"
    alt="$HOME/.claude/commands/tflow.md"
  else
    export CODEX_HOME="$HOME/custom codex"
    skills="$CODEX_HOME/skills"
    dest="$HOME/.agents/skills/tflow"
    alt="$skills/tflow"
  fi
  runtime="$skills/gstack"
  expect 1 install "$host"
  grep -q 'No gstack' "$tmp/err"
  [[ ! -e $HOME ]] || bad
  mkdir -p "$runtime/bin" "$runtime/lib" "$(dirname "$alt")"
  if [[ $host == claude ]]; then
    settings="$HOME/.claude/settings.json"
    alias_path="$HOME/.claude/commands/existing.md"
  else
    settings="$CODEX_HOME/config.toml"
    alias_path="$skills/existing"
  fi
  echo untouched >"$settings"
  ln -s "$tmp/project" "$alias_path"
  echo keep >"$skills/settings"
  for tool in paths slug checks skill-start design-build; do
    cp "$GSTACK_ROOT/bin/gstack-paths" "$runtime/bin/gstack-$tool"
  done
  for version in 1.99.9.0 1.113.0.99 invalid 1.113.1; do
    echo "$version" >"$runtime/VERSION"
    expect 1 install "$host"
    grep -q 'Upgrade' "$tmp/err"
  done
  echo 1.113.1.0 >"$runtime/VERSION"
  for name in autoplan plan-eng-review build-check review qa-only design-review browse ship; do
    if [[ $name == browse ]]; then
      expect 1 install "$host"
      grep -q -- '--add-include browse,build-check,design-review,plan-eng-review,qa-only' "$tmp/err"
      [[ ! -L $dest ]] || bad
    fi
    skill_dir
    mkdir -p "$dir"
    touch "$dir/.gstack-owned"
    echo "gstack-skill-start --skill $name" >"$dir/SKILL.md"
  done
  pstack="$HOME/.local/share/tflow/pstack"
  expect 1 install "$host"
  grep -Fq "git clone https://github.com/backnotprop/pstack \"$pstack\"" "$tmp/err"
  for skill in no-comments create-verification-skill correct unslop poteto-mode \
    principle-{laziness-protocol,subtract-before-you-add,model-the-domain,boundary-discipline,test-behavior-not-implementation,prove-it-works}; do
    mkdir -p "$pstack/skills/$skill"
    echo "$skill" >"$pstack/skills/$skill/SKILL.md"
  done
  mkdir "$pstack/skills/poteto-mode/playbooks"
  echo feature >"$pstack/skills/poteto-mode/playbooks/feature.md"
  expect 0 doctor "$host"
  checkout=$(dirname "$setup")
  for file in "$pstack"/skills/*/SKILL.md "$pstack/skills/poteto-mode/playbooks/feature.md" \
    "$runtime"/bin/gstack-{paths,slug,checks,skill-start,design-build} \
    "$runtime/lib" "$checkout"/stages/{run,rules,plan,build,checks,design}.md; do
    mv "$file" "$tmp/removed"
    expect 1 install "$host"
    grep -Fq "${file#"$checkout"/}" "$tmp/err" || bad
    [[ ! -L $dest ]] || bad
    mv "$tmp/removed" "$file"
  done
  for name in autoplan plan-eng-review build-check review qa-only design-review browse ship; do
    skill_dir
    mv "$dir/SKILL.md" "$tmp/removed"
    refused "gstack $name"
    echo "someone else's skill" >"$dir/SKILL.md"
    refused "gstack $name"
    mv "$tmp/removed" "$dir/SKILL.md"
  done
  if [[ $host == claude ]]; then
    unlink "$skills/review/.gstack-owned"
    refused "gstack review"
    touch "$skills/review/.gstack-owned"
    wrong=("$skills/ship")
  else
    mv "$checkout/codex/tflow/agents/openai.yaml" "$tmp/removed"
    refused "agents/openai.yaml"
    mv "$tmp/removed" "$checkout/codex/tflow/agents/openai.yaml"
    wrong=("$skills/ship" "$runtime/ship")
  fi
  name=ship
  skill_dir
  for place in "${wrong[@]}"; do
    mv "$dir" "$place"
    refused "gstack ship"
    mv "$place" "$dir"
  done
  unlink "$pstack/skills/correct/SKILL.md"
  expect 1 doctor "$host"
  grep -Fq "git -C \"$pstack\" pull" "$tmp/err"
  echo correct >"$pstack/skills/correct/SKILL.md"
  TFLOW_PSTACK=relative/pstack expect 1 install "$host"
  grep -q 'absolute path' "$tmp/err"
  mv "$dir/SKILL.md" "$tmp/skill"
  other="$HOME/.codex/skills/gstack-$name"
  if [[ $host == codex ]]; then other="$HOME/.claude/skills/$name"; fi
  mkdir -p "$other"
  cp "$tmp/skill" "$other/SKILL.md"
  expect 1 install "$host"
  grep -Fq "gstack $name" "$tmp/err"
  touch "$dir/SKILL.md"
  expect 1 doctor "$host"
  mv "$tmp/skill" "$dir/SKILL.md"
  chmod -x "$runtime/bin/gstack-checks"
  expect 1 install "$host"
  grep -Fq "$runtime/bin/gstack-checks" "$tmp/err"
  chmod +x "$runtime/bin/gstack-checks"
  mv "$pstack" "$tmp/pstack copy"
  TFLOW_PSTACK="$tmp/pstack copy" expect 0 doctor "$host"
  grep -Fq "pstack: $tmp/pstack copy" "$tmp/out"
  mv "$tmp/pstack copy" "$pstack"
  expect 0 doctor "$host"
  if [[ $host == claude ]]; then grep -Fq "qa-only: $runtime/qa-only/SKILL.md" "$tmp/out"; fi
  grep -q 'optional, absent' "$tmp/out"
  [[ ! -L $dest ]] || bad
  echo keep >"$alt"
  expect 1 install "$host"
  [[ $(<"$alt") == keep ]] || bad
  unlink "$alt"
  expect 0 install "$host"
  expect 0 install "$host"
  [[ -L $dest && -f $dest/SKILL.md ]] || bad
  grep -q '^name: tflow$' "$dest/SKILL.md"
  cmd=$(grep '^[(]unset CDPATH' "$dest/SKILL.md")
  bash -c "$cmd" >"$tmp/entry"
  grep -Fq "($host): $runtime" "$tmp/entry"
  grep -Fq "Installed: $dest" "$tmp/entry"
  grep -Fq "Stages: $(cd -P "$(dirname "$setup")" && pwd)/stages" "$tmp/entry"
  echo 1.114.0.0 >"$runtime/VERSION"
  mkdir -p "$HOME/.agents/skills/impeccable"
  echo optional >"$HOME/.agents/skills/impeccable/SKILL.md"
  expect 0 doctor "$host"
  grep -q 'impeccable/SKILL.md' "$tmp/out"
  original=$(readlink "$dest")
  sibling="$tmp/checkout with spaces"$'\n'
  mkdir -p "$sibling"
  cp "$setup" "$sibling/setup"
  if "$sibling/setup" uninstall "$host" 2>"$tmp/err"; then exit 1; fi
  [[ -L $dest ]] || bad
  mkdir -p "$tmp/tools"
  printf '%s\n' '#!/bin/bash' 'if [[ $1 != -n ]]; then unlink "$1"; echo concurrent >"$1"; fi' 'exec /bin/mv "$@"' >"$tmp/tools/mv"
  chmod +x "$tmp/tools/mv"
  PATH="$tmp/tools:$PATH" expect 1 uninstall "$host"
  [[ -f $dest && $(<"$dest") == concurrent ]] || bad
  unlink "$dest"
  for target in "$tmp/project" "$tmp/dangling" "$original"$'\n'; do
    ln -s "$target" "$dest"
    expect 1 install "$host"
    expect 1 doctor "$host"
    expect 1 uninstall "$host"
    [[ -L $dest ]] || bad
    unlink "$dest"
  done
  echo keep >"$dest"
  expect 1 uninstall "$host"
  expect 1 install "$host"
  expect 1 doctor "$host"
  [[ $(<"$dest") == keep ]] || bad
  unlink "$dest"
  mkdir "$dest"
  expect 1 install "$host"
  expect 1 doctor "$host"
  expect 1 uninstall "$host"
  rmdir "$dest"
  expect 0 install "$host"
  unlink "$runtime/VERSION"
  expect 1 doctor "$host"
  expect 0 uninstall "$host"
  expect 0 uninstall "$host"
  [[ ! -e $dest && ! -L $dest && $(<"$skills/settings") == keep && ! -e $tmp/executed ]] || bad
  [[ $(<"$settings") == untouched && $(readlink "$alias_path") == "$tmp/project" ]] || bad
  echo "$host: install, doctor, entry, conflict and uninstall checks passed"
done
