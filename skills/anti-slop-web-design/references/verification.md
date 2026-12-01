# Verification protocol

Verification is part of handoff, not an afterthought. Use this log for Screen and Flow work; use the relevant rows only for Tweak. Evidence means a command output, a screenshot, or a described observation from an actual render. If a tool is unavailable, write `not run` and why—never mark a pass without evidence.

## 1. Automated checks

```text
scripts/verify.sh                  [pass / fail / not run + output]
repo lint                          [command + result]
typecheck                          [command + result]
build                              [command + result]
tests                              [command + result]
console errors after change        [none / listed]
```

Discover commands from `package.json`, `pyproject.toml`, `Makefile`, or the project docs. Do not invent a framework or silence failures.

## 2. Rendered checks

```text
viewport 360 px                    [screenshot or observation]
viewport 768 px                    [screenshot or observation]
viewport 1440 px                   [screenshot or observation]
long content / long labels         [screenshot or observation]
empty / loading / error / success  [screenshot or observation for each relevant state]
dark mode                          [screenshot or observation]
forced-colors / high contrast      [screenshot or observation]
keyboard only (Tab, Enter, Esc)    [observation]
screen reader labels               [observation]
prefers-reduced-motion: reduce     [observation; final state visible]
```

## 3. Rule checks

```text
one grid and spacing scale         [pass / fail + note]
aligned edges and baselines        [pass / fail + note]
stable image boxes, no distortion  [pass / fail + note]
one icon set and stroke weight     [pass / fail + note]
no emoji logo or icon              [pass / fail + note]
no blue tap/hover flash            [pass / fail + note]
visible on-theme focus ring        [pass / fail + note]
no decorative gradient             [pass / fail + note]
every control works as labeled     [pass / fail + note]
feedback within 100 ms             [pass / fail + note]
skeleton ends in a real state      [pass / fail + note]
no orphaned animation or RAF loop  [pass / fail + note]
claims and data are real           [pass / fail + note]
component inventory complete       [pass / fail + components checked]
component states complete          [pass / fail + note]
component a11y/focus/responsive    [pass / fail + note]
no dead/fake component behavior    [pass / fail + note]
```

## 4. Taste filter

```text
exceptions consulted               [yes / no]
findings filtered by scope         [yes / no]
new decisions written to taste.md  [yes / no + lines]
```

## 5. Final statement

State what was run, what passed, what failed and was fixed, and what could not be checked. Do not claim polish, security, or completeness that was not demonstrated.
