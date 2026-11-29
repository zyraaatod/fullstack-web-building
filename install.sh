#!/bin/sh
set -eu

ROOT=$(cd "$(dirname "$0")" && pwd)
SOURCE="$ROOT/skills/anti-slop-web-design"
NAME="anti-slop-web-design"
FORCE=0

for arg in "$@"; do
  case "$arg" in
    --force) FORCE=1 ;;
    -h|--help)
      printf 'Usage: ./install.sh [--force]\n'
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n' "$arg" >&2
      exit 1
      ;;
  esac
done

if [ ! -f "$SOURCE/SKILL.md" ]; then
  printf 'Skill source not found: %s\n' "$SOURCE" >&2
  exit 1
fi

set -- "$HOME/.config/opencode/skill/$NAME" "$HOME/.agents/skills/$NAME" "$HOME/.claude/skills/$NAME" "$HOME/.codex/skills/$NAME"

for target in "$@"; do
  if [ -e "$target" ] && [ "$FORCE" -eq 0 ]; then
    printf 'skip      %s (exists; use --force to replace)\n' "$target"
    continue
  fi
  mkdir -p "$(dirname "$target")"
  rm -rf "$target"
  cp -R "$SOURCE" "$target"
  printf 'installed %s\n' "$target"
done

printf '\nRestart your AI tool to load the updated skill.\n'
