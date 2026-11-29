# fullstack-web-building

One Agent Skill for designing, building, debugging, and verifying websites that feel specific, tidy, and finished—never like a generic AI template. The `anti-slop-web-design` skill covers brief intake, a persistent Taste profile, anti-clutter and anti-cheap-gradient rules, no emoji logos, no default blue click/hover flash, a motion budget (GSAP/ScrollTrigger, Motion, Lenis, parallax), skeleton shimmer, visual feedback, Floating Pill, Command Palette, landing page anatomy, and modern web practice.

The skill follows the [Agent Skills](https://agentskills.io/) convention: a single folder with `SKILL.md` (`name` and `description` frontmatter) plus `references/`. That convention is understood by many coding agents.

## Repository contents

```
skills/anti-slop-web-design/
├── SKILL.md
├── agents/openai.yaml
├── references/
│   ├── project-intake.md
│   ├── taste.md
│   ├── recipes.md
│   ├── profile.md
│   ├── verification.md
│   └── agent-compat.md
└── scripts/
    ├── init-taste.sh
    └── verify.sh
install.sh
AGENTS.md  ·  CLAUDE.md  ·  GEMINI.md
LICENSE
```

## Strengths

- **Brief-first.** The mode fast path and one grouped batch of blocking questions gather purpose, audience, content, and constraints before code. "You decide" is a valid answer that is recorded and acted on.
- **Persistent Taste profile.** Choices, rejections, and scoped exceptions live in `.deslop/taste.md` and outrank generic checklists, except where legibility and correctness are at stake.
- **Observable anti-slop checks.** Generic hero-plus-three-cards, decorative glass/blobs, random badges, filler copy, fabricated claims, and motion without a job are rejected with reasons, not taste alone.
- **Measurable anti-clutter.** One grid, one spacing scale, consistent text roles, stable image boxes, and explicit checks at 360/768/1440 px including long-content cases.
- **No cheap decoration.** Gradients are allowed only for depth, state, or data, with at most two palette stops, verified contrast, and a recorded scope.
- **No emoji logos and no blue interaction flash.** Emoji are replaced by SVG/XML or proper icon assets; default blue tap/hover effects are replaced by theme-colored states while `:focus-visible` stays visible.
- **Modern interaction spec.** GSAP contexts with cleanup and `matchMedia`, Motion for component state, Lenis wired correctly to ScrollTrigger, bounded GPU-friendly parallax, layout-stable skeleton shimmer, feedback within 100 ms, Floating Pill, and a working Command Palette.
- **Motion budget.** CSS transitions by default; each of Motion, GSAP, Lenis, and parallax must be named in the brief with a reason and one owner.
- **Landing page anatomy.** Sections follow the visitor's decision path; one primary action per viewport; no section without a job.
- **Honest verification.** `scripts/verify.sh`, a fixed browser protocol, and an evidence log make checks repeatable; anything not checked is reported as not checked.
- **Cross-agent.** One standard skill folder, plus CLI install, context-file fallbacks, and per-agent paths.

## How common gaps are handled

| Earlier gap | Built-in mechanism |
|---|---|
| Too heavy for a small fix | **Scope modes and fast path**: Tweak / Screen / Flow. A narrow non-visual bug skips the theme question, intake, and full gates; only relevant gates run. |
| Depends on user decisions | **One grouped batch, max four blocking questions**, concrete options, and an explicit "you decide" protocol that records assumptions and continues instead of stalling or guessing silently. |
| Taste profile hard to maintain | `scripts/init-taste.sh <project>` creates `taste.md`, `recipes.md`, and `profile.md` from templates; a dated one-line log format and a re-audit step make recording automatic. Legacy `gosto.md` is honored. |
| Motion libraries can be over-engineered | **Motion budget defaults to none**: CSS first, and GSAP, Motion, Lenis, or parallax only with a named reason in the brief and a single owner per element. |
| Guidance is not real testing | **`references/verification.md`** gives a fixed evidence log for automated checks, rendered viewports, states, keyboard, forced-colors, and reduced motion. `scripts/verify.sh` checks the skill itself; project lint/build/test commands are discovered, never guessed. |
| No bundled tooling | Bundled scripts handle install, Taste initialization, and integrity checks. Project checks use the repository's own tooling, so no framework or dependency is assumed. |
| Mixed-language instructions | All skill files, templates, and docs are English. `scripts/verify.sh` fails if legacy mixed-language markers return. |
| Uneven agent support | `install.sh` covers opencode, `~/.agents/skills`, Claude Code, Codex, and Cursor-style paths, plus `--target DIR` and `--project DIR`. `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md` provide context fallback; `openai.yaml` supplies agent metadata; `references/agent-compat.md` documents every path. |
| Reload needed after install | The installer prints an explicit restart instruction and the compatibility reference lists reload steps for each agent. |
| Default blue tap/hover flash | Explicit rule plus gate: `-webkit-tap-highlight-color: transparent`, theme-colored hover/active states, and a visible on-theme `:focus-visible` ring. |
| Emoji used as a logo or icon | Explicit rule plus gate: SVG/XML or a proper icon asset with an accessible name, one stroke weight, and one grid. |

## Installation

### One command

```bash
git clone https://github.com/zyraaatod/fullstack-web-building.git
cd fullstack-web-building
./install.sh
```

```text
Usage: ./install.sh [--force] [--no-global] [--target DIR] [--project DIR]
```

The installer copies the skill to each global location it finds and skips existing folders unless `--force` is given. Use `--target` for any other agent's skill directory and `--project <dir>` for project-local installation. Restart the agent afterward.

### Manual paths

| Agent / loader | Global skill directory |
|---|---|
| opencode | `~/.config/opencode/skill/anti-slop-web-design/` |
| opencode external skills | `~/.agents/skills/anti-slop-web-design/` |
| Claude Code | `~/.claude/skills/anti-slop-web-design/` |
| Codex / OpenAI agents | `~/.codex/skills/anti-slop-web-design/` |
| Cursor-style loaders | `~/.cursor/skills/anti-slop-web-design/` |
| Any Agent Skills agent | `install.sh --target <documented skill dir>` |

Project-local: `<project>/.opencode/skill/anti-slop-web-design/` or `<project>/.claude/skills/anti-slop-web-design/`. opencode can also read any parent folder via `skills.paths` in `opencode.json`. See [agent compatibility](skills/anti-slop-web-design/references/agent-compat.md) for details and reload steps.

## Verify the installation

Ask the agent: "Use anti-slop-web-design to build my landing page." The skill is active when it:

1. asks "What theme concept will you use?" before designing;
2. checks or creates `.deslop/taste.md`;
3. names anti-clutter, anti-cheap gradients, no blue click/hover flash, no emoji icons, and the verification gates during review.

To check the package itself:

```bash
./skills/anti-slop-web-design/scripts/verify.sh
```

## Usage

1. Answer the theme question and the short intake; "you decide" delegates choices to the agent.
2. Let the agent write the compact brief, tokens, and motion budget before code.
3. Correct visual decisions; the agent writes them into the Taste profile.
4. Ask the agent to run `scripts/verify.sh`, the project's lint/typecheck/build/tests, and the rendered verification log.

## Attribution

The Taste profile pattern (choices, rejections, scoped exceptions, screen roles) is adapted from the **deslop** skill by [Guto](https://byguto.com) / [@henrik404](https://x.com/henrik404), whose "ask before deciding" and "show, don't describe" approach shaped this work.

## License

MIT. See [LICENSE](LICENSE).
