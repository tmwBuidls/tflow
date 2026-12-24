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
  pstack="$HOME/.local/share/tflow/pstack"
  expect 1 install "$host"
  grep -Fq "git clone https://github.com/backnotprop/pstack \"$pstack\"" "$tmp/err"
  [[ ! -e $HOME ]] || bad
  mkdir -p "$skills" "$(dirname "$alt")"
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
  for skill in create-verification-skill correct poteto-mode \
    principle-{laziness-protocol,subtract-before-you-add,model-the-domain,boundary-discipline,test-behavior-not-implementation,prove-it-works}; do
    mkdir -p "$pstack/skills/$skill"
    echo "$skill" >"$pstack/skills/$skill/SKILL.md"
  done
  expect 0 doctor "$host"
  checkout=$(dirname "$setup")
  for file in "$pstack"/skills/*/SKILL.md "$checkout/$host/tflow/SKILL.md" \
    "$checkout"/stages/{run,risky,design,picks,ship}.md; do
    mv "$file" "$tmp/removed"
    expect 1 install "$host"
    grep -Fq "${file#"$checkout"/}" "$tmp/err" || bad
    [[ ! -L $dest ]] || bad
    mv "$tmp/removed" "$file"
  done
  if [[ $host == codex ]]; then
    mv "$checkout/codex/tflow/agents/openai.yaml" "$tmp/removed"
    refused "agents/openai.yaml"
    mv "$tmp/removed" "$checkout/codex/tflow/agents/openai.yaml"
  fi
  unlink "$pstack/skills/correct/SKILL.md"
  expect 1 doctor "$host"
  grep -Fq "git -C \"$pstack\" pull" "$tmp/err"
  echo correct >"$pstack/skills/correct/SKILL.md"
  TFLOW_PSTACK=relative/pstack expect 1 install "$host"
  grep -q 'absolute path' "$tmp/err"
  mv "$pstack" "$tmp/pstack copy"
  TFLOW_PSTACK="$tmp/pstack copy" expect 0 doctor "$host"
  grep -Fq "pstack: $tmp/pstack copy" "$tmp/out"
  mv "$tmp/pstack copy" "$pstack"
  expect 0 doctor "$host"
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
  grep -Fq "pstack: $pstack" "$tmp/entry"
  grep -Fq "Installed: $dest" "$tmp/entry"
  grep -Fq "Stages: $(cd -P "$(dirname "$setup")" && pwd)/stages" "$tmp/entry"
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
  mv "$pstack" "$tmp/$host pstack"
  expect 1 doctor "$host"
  expect 0 uninstall "$host"
  expect 0 uninstall "$host"
  [[ ! -e $dest && ! -L $dest && $(<"$skills/settings") == keep ]] || bad
  [[ $(<"$settings") == untouched && $(readlink "$alias_path") == "$tmp/project" ]] || bad
  echo "$host: install, doctor, entry, conflict and uninstall checks passed"
done
