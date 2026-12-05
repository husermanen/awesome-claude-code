# Claude Code adapter

Copy this file to the root of a project as `CLAUDE.md`. Don't edit the shared rules here; they live in `AGENTS.md`.

@../AGENTS.md

## Claude-specific notes
- Use `/memory` or this file for anything that should load in every session of this project.
- Use the `skills/` files as the source for any custom slash commands or subagent prompts. Don't duplicate their steps.
- For coding tasks, follow the permission levels in `policy/permissions.md`. Use plan mode for changes touching more than three files.
