#!/bin/sh
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
TEMPLATES="$ROOT/references"
PROJECT="${1:-.}"
DEST="$PROJECT/.deslop"

mkdir -p "$DEST"

for file in taste.md recipes.md profile.md; do
  if [ -e "$DEST/$file" ]; then
    printf 'skip      %s\n' "$DEST/$file"
  else
    cp "$TEMPLATES/$file" "$DEST/$file"
    printf 'created   %s\n' "$DEST/$file"
  fi
done

printf '\nFill in %s as decisions are made; do not edit the skill templates.\n' "$DEST"
