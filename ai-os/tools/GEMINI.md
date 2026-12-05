# Gemini adapter

Setup for each project:
1. Copy the whole `ai-os/` folder into the project root, so it sits at `<project>/ai-os/`.
2. Copy this file to the project root as `GEMINI.md`.

The import below resolves relative to the project root. Edit the shared rules in `ai-os/AGENTS.md` in the source folder, then recopy the folder.

@ai-os/AGENTS.md

## Gemini-specific notes
- Prefer Gemini for long documents and Google Workspace sources. Cite the file or link for every claim taken from them.
- If your Gemini CLI version doesn't load `@` imports, paste the contents of `ai-os/AGENTS.md` below this line instead. Pasted text is not checked by `scripts/check.sh`, so recopy it after every change.
