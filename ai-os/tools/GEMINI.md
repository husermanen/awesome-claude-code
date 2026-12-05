# Gemini adapter

Copy this file to the project root as `GEMINI.md`, and copy `AGENTS.md` into the same folder. Imports resolve relative to the file that contains them, so `AGENTS.md` must sit beside `GEMINI.md`. Edit the shared rules in `ai-os/AGENTS.md` and recopy.

@AGENTS.md

## Gemini-specific notes
- Prefer Gemini for long documents and Google Workspace sources. Cite the file or link for every claim taken from them.
- If Gemini CLI doesn't load `@` imports in your version, paste the contents of `AGENTS.md` below this line instead, and keep the two copies in sync with `scripts/check.sh`.
