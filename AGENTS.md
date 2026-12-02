# AGENTS.md — gamedev-god-ghia

**gamedev-god-ghia** is **ghia**'s unified AI game-development platform featuring **303 agent skills**, **14 slash commands**, **engine plugins/addons**, and **MCP servers** for Unity, Unreal Engine, Godot, Blender, Roblox Studio, and cross-engine playtesting.

## Discovery Paths
- **Skills (`303`)**: `skills/<skill-name>/SKILL.md` (also symlinked at `.agents/skills` and `.claude/skills`)
- **Commands (`14`)**: `.claude/commands/<command>.md`
- **Master MCP Config**: `.mcp.json`
- **Engine Modules**: `engines/{unity,unreal,godot,blender,roblox,cross-engine}/ghia-*`

## Routing Guide
- **Unity**: `engines/unity/` (`ghia-unity-dotnet`, `ghia-unity-python`, `ghia-unity-node`, `ghia-unity-playtest`)
- **Unreal Engine**: `engines/unreal/` (`ghia-unreal-cpp`, `ghia-unreal-python`, `ghia-unreal-dotnet`, `ghia-unreal-stdio`, `ghia-unreal-skills`)
- **Godot**: `engines/godot/` (`ghia-godot-desktop`, `ghia-godot-node`, `ghia-godot-agent`)
- **Blender**: `engines/blender/` (`ghia-blender-skills`, `ghia-blender-relay`, `ghia-blender-mcp`, `ghia-blender-server`, `ghia-blender-studio`)
- **Roblox Studio**: `engines/roblox/` (`ghia-roblox-plugin`, `ghia-roblox-devkit`, `ghia-roblox-studio`)
- **Cross-Engine & Playtesting**: `engines/cross-engine/` (`ghia-all-in-one`, `ghia-skills-core`, `ghia-skills-extra`, `ghia-skills-forge`, `ghia-playtester`)
