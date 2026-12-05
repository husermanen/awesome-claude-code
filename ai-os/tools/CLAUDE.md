# Claude Code adapter

Setup for each project:
1. Copy the whole `ai-os/` folder into the project root, so it sits at `<project>/ai-os/`.
2. Copy this file to the project root as `CLAUDE.md`.

The import below resolves relative to the project root, so it needs `ai-os/` beside `CLAUDE.md`. Don't edit the shared rules in the copy. Edit `ai-os/AGENTS.md` in the source folder, then recopy.

@ai-os/AGENTS.md

## Claude-specific notes
- Use `/memory` or this file for anything that should load in every session of this project.
- Use the files in `ai-os/skills/` as the source for any custom slash commands or subagent prompts. Don't duplicate their steps.
- For coding tasks, follow the permission levels in `ai-os/policy/permissions.md`. Use plan mode for changes touching more than three files.
