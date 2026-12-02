---
description: Route any game-development task across ghia's engines, 303 skills, and MCP servers
argument-hint: "[unity|unreal|godot|blender|roblox|playtest] <task description>"
---

Route and execute the requested game-development task in **gamedev-god-ghia**: $ARGUMENTS

1. Identify the target engine (`unity`, `unreal`, `godot`, `blender`, `roblox`, or `cross-engine`) from the prompt or workspace files.
2. Consult `AGENTS.md` and `.mcp.json` to select the matching `engines/<engine>/ghia-*` module(s) and MCP server(s).
3. Load any relevant `SKILL.md` skills from `skills/` before making changes, then execute and verify the task.
