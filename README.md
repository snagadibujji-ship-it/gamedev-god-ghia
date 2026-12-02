# gamedev-god-ghia

**gamedev-god-ghia** — Created by **ghia**.

An all-in-one AI game-development platform featuring **303 agent skills**, **14 slash commands**, **14 MCP servers**, and **25 engine modules** across **Unity**, **Unreal Engine**, **Godot**, **Blender**, **Roblox Studio**, and **automated playtesting**.

## Directory Structure

```text
gamedev-god-ghia/
├── .mcp.json                 # Master MCP server registry (ghia-*)
├── AGENTS.md                 # Agent routing & discovery guide
├── .agents/skills -> skills  # Auto-discovery symlink
├── .claude/
│   ├── skills -> ../skills   # Auto-discovery symlink
│   └── commands/             # 14 slash commands
├── skills/                   # 303 SKILL.md agent skills
├── scripts/
│   └── setup-all.sh          # Dependency installer per engine or all
└── engines/
    ├── unity/                # ghia-unity-{dotnet,python,node,playtest}
    ├── unreal/               # ghia-unreal-{cpp,python,dotnet,stdio,skills}
    ├── godot/                # ghia-godot-{desktop,node,agent}
    ├── blender/              # ghia-blender-{skills,relay,mcp,server,studio}
    ├── roblox/               # ghia-roblox-{plugin,devkit,studio}
    └── cross-engine/         # ghia-all-in-one, ghia-skills-{core,extra,forge}, ghia-playtester
```

## Quick Start

Install dependencies for a specific engine or everything:

```bash
chmod +x scripts/setup-all.sh
./scripts/setup-all.sh godot    # or: unity | unreal | blender | cross-engine | all
```
