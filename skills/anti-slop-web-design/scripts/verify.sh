#!/bin/sh
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
SKILL="$ROOT/SKILL.md"
FAILED=0

check() {
  if eval "$1"; then
    printf 'pass  %s\n' "$2"
  else
    printf 'FAIL  %s\n' "$2"
    FAILED=1
  fi
}

check "[ -f \"$SKILL\" ]" "SKILL.md exists"
check "grep -q '^name: anti-slop-web-design$' \"$SKILL\"" "frontmatter name"
check "grep -q '^description: .' \"$SKILL\"" "frontmatter description"
check "[ \"\$(basename \"$ROOT\")\" = 'anti-slop-web-design' ]" "folder name matches skill name"

for link in $(grep -o '](references/[^)]*)' "$SKILL" | sed 's/^](//; s/)$//' | sort -u); do
  check "[ -f \"$ROOT/$link\" ]" "reference link $link"
done

check "grep -qi 'No blue tap or hover flash' \"$SKILL\"" "no-blue-click rule"
check "grep -qi 'Logo and brand mark: no emoji' \"$SKILL\"" "no-emoji-logo rule"
check "grep -qi 'Motion budget' \"$SKILL\"" "motion budget"
check "grep -qi 'Scope modes and fast path' \"$SKILL\"" "scope fast path"
check "grep -qi 'scripts/init-taste.sh' \"$SKILL\"" "taste initialization"
check "grep -qi 'verification.md' \"$SKILL\"" "verification protocol"
check "grep -qi 'Pinterest/web, no copy' \"$SKILL\"" "Pinterest inspiration workflow"
check "grep -qi 'Deep-dive question bank' \"$ROOT/references/project-intake.md\"" "deep-dive intake questions"
check "grep -qi 'components.md' \"$SKILL\"" "component catalog reference"
check "grep -qi 'Anti-slop components' \"$SKILL\"" "component anti-slop gate"
check "grep -qi 'Cross-agent use' \"$SKILL\"" "cross-agent section"
check "[ -f \"$ROOT/references/components.md\" ]" "components.md exists"

if grep -Eiq 'berantakan|konsep thema|gradasi murahan|kerapian audit|objek lain' "$SKILL" "$ROOT/references/"*.md; then
  check "false" "English-only vocabulary"
else
  check "true" "English-only vocabulary"
fi

if [ -f "$ROOT/../../install.sh" ]; then
  check "sh -n \"$ROOT/../../install.sh\"" "install.sh syntax"
fi
check "sh -n \"$ROOT/scripts/init-taste.sh\"" "init-taste.sh syntax"
check "sh -n \"$ROOT/scripts/verify.sh\"" "verify.sh syntax"

if grep -rEiq 'gho_[A-Za-z0-9]|ghp_[A-Za-z0-9]|BEGIN (RSA|OPENSSH|PRIVATE) KEY' "$ROOT" "$ROOT/../README.md" 2>/dev/null; then
  check "false" "no secrets in files"
else
  check "true" "no secrets in files"
fi

if [ "$FAILED" -ne 0 ]; then
  printf '\nVerification failed. Fix the FAIL lines above.\n' >&2
  exit 1
fi

printf '\nSkill verification passed.\n'
