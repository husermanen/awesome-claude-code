# Claude Code adapter

Copy this file to the root of a project as `CLAUDE.md`, and copy `AGENTS.md` into the same folder. Imports resolve relative to the file that contains them, so `AGENTS.md` must sit beside `CLAUDE.md`. Don't edit the shared rules in the copy; edit `ai-os/AGENTS.md` and recopy.

@AGENTS.md

## Claude-specific notes
- Use `/memory` or this file for anything that should load in every session of this project.
- Use the `skills/` files as the source for any custom slash commands or subagent prompts. Don't duplicate their steps.
- For coding tasks, follow the permission levels in `policy/permissions.md`. Use plan mode for changes touching more than three files.
