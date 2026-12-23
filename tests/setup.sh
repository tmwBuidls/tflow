#!/usr/bin/env bash
set -euo pipefail
unset CDPATH CODEX_HOME CLAUDE_CONFIG_DIR
root=$(cd -P "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
tmp=$(cd -P "$tmp" && pwd)
trap 'rm -rf "$tmp"' EXIT
trap 'echo "Failure at line $LINENO" >&2' ERR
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
  if (( status )); then [[ -s $tmp/err ]]; fi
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
  [[ ! -e $HOME ]]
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
  for name in autoplan office-hours qa review ship browse build-check design-review design-shotgun; do
    if [[ $name == browse ]]; then
      expect 1 install "$host"
      grep -q -- '--add-include browse,build-check,design-review,design-shotgun' "$tmp/err"
      [[ ! -L $dest ]]
    fi
    dir="$skills/gstack-$name"
    if [[ $host == claude && $name != ship ]]; then dir="$skills/$name"; fi
    mkdir -p "$dir"
    touch "$dir/.gstack-owned"
    echo "gstack-skill-start --skill $name" >"$dir/SKILL.md"
  done
  mv "$dir/SKILL.md" "$tmp/skill"
  other="$HOME/.codex/skills/gstack-$name"
  if [[ $host == codex ]]; then other="$HOME/.claude/skills/$name"; fi
  mkdir -p "$other"
  cp "$tmp/skill" "$other/SKILL.md"
  expect 1 install "$host"
  touch "$dir/SKILL.md"
  expect 1 doctor "$host"
  mv "$tmp/skill" "$dir/SKILL.md"
  chmod -x "$runtime/bin/gstack-checks"
  expect 1 install "$host"
  chmod +x "$runtime/bin/gstack-checks"
  expect 0 doctor "$host"
  grep -q 'optional, absent' "$tmp/out"
  [[ ! -L $dest ]]
  echo keep >"$alt"
  expect 1 install "$host"
  [[ $(<"$alt") == keep ]]
  unlink "$alt"
  expect 0 install "$host"
  expect 0 install "$host"
  [[ -L $dest && -f $dest/SKILL.md ]]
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
  [[ -L $dest ]]
  mkdir -p "$tmp/tools"
  printf '%s\n' '#!/bin/bash' 'if [[ $1 != -n ]]; then unlink "$1"; echo concurrent >"$1"; fi' 'exec /bin/mv "$@"' >"$tmp/tools/mv"
  chmod +x "$tmp/tools/mv"
  PATH="$tmp/tools:$PATH" expect 1 uninstall "$host"
  [[ -f $dest && $(<"$dest") == concurrent ]]
  unlink "$dest"
  for target in "$tmp/project" "$tmp/dangling" "$original"$'\n'; do
    ln -s "$target" "$dest"
    expect 1 install "$host"
    expect 1 uninstall "$host"
    [[ -L $dest ]]
    unlink "$dest"
  done
  echo keep >"$dest"
  expect 1 uninstall "$host"
  expect 1 install "$host"
  [[ $(<"$dest") == keep ]]
  unlink "$dest"
  mkdir "$dest"
  expect 1 install "$host"
  expect 1 uninstall "$host"
  rmdir "$dest"
  expect 0 install "$host"
  unlink "$runtime/VERSION"
  expect 1 doctor "$host"
  expect 0 uninstall "$host"
  expect 0 uninstall "$host"
  [[ ! -e $dest && ! -L $dest && $(<"$skills/settings") == keep && ! -e $tmp/executed ]]
  [[ $(<"$settings") == untouched && $(readlink "$alias_path") == "$tmp/project" ]]
  echo "$host: install, doctor, entry, conflict and uninstall checks passed"
done
