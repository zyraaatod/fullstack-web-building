#!/bin/sh
set -eu

ROOT=$(cd "$(dirname "$0")" && pwd)
SOURCE="$ROOT/skills/anti-slop-web-design"
NAME="anti-slop-web-design"
FORCE=0
GLOBAL=1
PROJECT=""
EXTRA=""

while [ $# -gt 0 ]; do
  case "$1" in
    --force) FORCE=1 ;;
    --no-global) GLOBAL=0 ;;
    --target)
      [ $# -ge 2 ] || { printf '--target needs a directory\n' >&2; exit 1; }
      EXTRA="$EXTRA
$2"
      shift
      ;;
    --project)
      [ $# -ge 2 ] || { printf '--project needs a directory\n' >&2; exit 1; }
      PROJECT="$2"
      shift
      ;;
    -h|--help)
      printf 'Usage: ./install.sh [--force] [--no-global] [--target DIR] [--project DIR]\n'
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n' "$1" >&2
      exit 1
      ;;
  esac
  shift
done

if [ ! -f "$SOURCE/SKILL.md" ]; then
  printf 'Skill source not found: %s\n' "$SOURCE" >&2
  exit 1
fi

TARGETS=""

if [ "$GLOBAL" -eq 1 ]; then
  TARGETS="$TARGETS
$HOME/.config/opencode/skill/$NAME
$HOME/.agents/skills/$NAME
$HOME/.claude/skills/$NAME
$HOME/.codex/skills/$NAME
$HOME/.cursor/skills/$NAME"
fi

if [ -n "$PROJECT" ]; then
  TARGETS="$TARGETS
$PROJECT/.opencode/skill/$NAME
$PROJECT/.claude/skills/$NAME"
fi

TARGETS="$TARGETS$EXTRA"

while IFS= read -r target; do
  [ -n "$target" ] || continue
  if [ -e "$target" ] && [ "$FORCE" -eq 0 ]; then
    printf 'skip      %s (exists; use --force to replace)\n' "$target"
    continue
  fi
  mkdir -p "$(dirname "$target")"
  rm -rf "$target"
  cp -R "$SOURCE" "$target"
  printf 'installed %s\n' "$target"
done <<EOF
$TARGETS
EOF

printf '\nRestart your AI tool to load the updated skill.\n'
