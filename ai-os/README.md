# AI OS

A personal operating system for the AIs you use: Claude, ChatGPT, Gemini and Google Antigravity.

The idea: **one source of truth, copied into each project, with thin adapters that point to it.**

```
ai-os/                     ← this folder (the source). Copy all of it into each project.
├── AGENTS.md              ← canonical rules + context (edit this one)
├── memory/                ← who you are, projects, decisions, glossary
├── routing/roles.md       ← which AI does which job, and how work hands off
├── skills/                ← reusable workflows (written once, used by every AI)
├── policy/permissions.md  ← what each AI may touch, what needs your approval
├── tools/                 ← adapter files, one per product (copy from here)
├── logs/                  ← handoff notes (git-ignored; template is tracked)
├── FORGOTTEN.md           ← gaps to fill, in priority order
└── scripts/check.sh       ← checks the source, and optionally a project's copies
```

All paths inside `AGENTS.md` are relative to `ai-os/`, so the whole folder has to travel together.

## Setup per project

1. Copy the whole `ai-os/` folder into the project root, so it sits at `<project>/ai-os/`.
2. Copy the adapter for each tool to the project root, as shown below.
3. Check the copy: `bash ai-os/scripts/check.sh <project>` (see "Checking copies").

| Tool | Adapter file (from `tools/`) | Copy to project root as | How it reads the rules |
|---|---|---|---|
| Claude Code | `CLAUDE.md` | `CLAUDE.md` | Imports `@ai-os/AGENTS.md` |
| Gemini CLI | `GEMINI.md` | `GEMINI.md` | Imports `@ai-os/AGENTS.md` (paste fallback in the file) |
| Codex | `codex-AGENTS.md` | `AGENTS.md` | Told to read `ai-os/AGENTS.md`; Codex doesn't import files |
| Google Antigravity | `antigravity-rules.md` | Paste into Antigravity's rules | Told to open `ai-os/AGENTS.md`; pasted text isn't checked |
| ChatGPT (chat app) | `chatgpt-custom-instructions.md` | Paste into custom instructions, and upload files to a Project | Custom instructions point to `AGENTS.md`; Project files are uploads, not links |

Product labels and behaviour change often. Check each tool's current docs before relying on a file name or menu path.

## Daily use

1. Start a task in whichever AI fits (see `routing/roles.md`).
2. Tell it to read `AGENTS.md` and the relevant `skills/` file.
3. At the end, ask for a handoff note using `skills/handoff.md`. Save it in `logs/`.
4. When you make a lasting decision, propose it for `memory/decisions.md` and add it after you approve.

## Maintenance

1. Edit rules in `ai-os/AGENTS.md` (or the other source files) only.
2. Run `bash ai-os/scripts/check.sh` to check the source.
3. Recopy the whole `ai-os/` folder into every project, and recopy any changed adapter to its project-root location.
4. Run `bash ai-os/scripts/check.sh <project>` for each project. Recopy anything it reports as out of sync.
5. Re-paste anything you pasted by hand (Antigravity rules, Gemini fallback, ChatGPT instructions). The check can't see those.
6. Re-upload changed files to any ChatGPT or Gemini Project.

## Checking copies

- `bash ai-os/scripts/check.sh` checks the source: required files, adapter import lines, and ChatGPT block lengths.
- `bash ai-os/scripts/check.sh <project>` also compares `<project>/ai-os/` with the source, and compares the project-root adapters (`CLAUDE.md`, `GEMINI.md`, `AGENTS.md`) with their templates in `tools/`.
- It cannot check pasted text or app settings. Review those by hand.
- `logs/` is excluded from the comparison, since each project keeps its own handoff notes.
