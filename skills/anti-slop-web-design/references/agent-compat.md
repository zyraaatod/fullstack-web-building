# Cross-agent compatibility

The skill is a standard Agent Skills folder: `SKILL.md` with `name` and `description` frontmatter, plus `references/`. Any agent that implements that convention can load it. `install.sh` copies it to the common locations below; use `--target <dir>` for any additional agent, or `--project <dir>` for project-local installs.

## Global skill directories

| Agent / loader | Directory |
|---|---|
| opencode | `~/.config/opencode/skill/anti-slop-web-design/` |
| skills from external paths (opencode) | `~/.agents/skills/anti-slop-web-design/` |
| Claude Code | `~/.claude/skills/anti-slop-web-design/` |
| Codex / OpenAI agents | `~/.codex/skills/anti-slop-web-design/` |
| Cursor-style skill loaders | `~/.cursor/skills/anti-slop-web-design/` |
| Any other Agent Skills agent | `~/.<agent>/skills/anti-slop-web-design/` via `install.sh --target` |

Support for a specific directory depends on the agent version. When unsure, use `--target` with the path documented by that agent, or install project-local.

## Project-local directories

| Agent | Directory |
|---|---|
| opencode | `<project>/.opencode/skill/anti-slop-web-design/` |
| Claude Code | `<project>/.claude/skills/anti-slop-web-design/` |
| Any agent with a skill folder | `<project>/<agent-skill-dir>/anti-slop-web-design/` |

For opencode, `skills.paths` in `opencode.json` can point to any parent directory that contains skill folders:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "skills": { "paths": ["./skills"] }
}
```

## Context-file fallback

Agents that read repository context files but do not implement Agent Skills still get the instruction through these root files:

- `AGENTS.md` — generic agent context
- `CLAUDE.md` — Claude Code context
- `GEMINI.md` — Gemini CLI context

Each points to `skills/anti-slop-web-design/SKILL.md` and triggers on website or interface work.

## OpenAI agent metadata

`skills/anti-slop-web-design/agents/openai.yaml` supplies a display name, short description, and default prompt for agents that read it.

## Reload

Skills are loaded at agent startup. Quit and restart the agent after installing or updating. For project-local installs, restart the agent with the project as its working directory.

## Verify recognition

Ask: "Use anti-slop-web-design to build my landing page." The skill is active when the agent asks for the theme concept, checks or creates `.deslop/taste.md`, and names the anti-clutter, anti-cheap-gradient, no-blue-click, and verification rules.
