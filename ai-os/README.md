# AI OS

A personal operating system for the AIs you use: Claude, ChatGPT, Gemini and Google Antigravity.

The idea: **one source of truth, many thin adapters.**

```
ai-os/
├── AGENTS.md            ← canonical rules + context (edit this one)
├── memory/              ← who you are, projects, decisions, glossary
├── routing/roles.md     ← which AI does which job, and how work hands off
├── skills/              ← reusable workflows (written once, used by every AI)
├── policy/permissions.md← what each AI may touch, what needs your approval
├── tools/               ← small adapter files, one per product
├── logs/                ← handoff notes between sessions and between AIs
├── FORGOTTEN.md         ← gaps to fill, in priority order
└── scripts/check.sh     ← sanity check: are the files present and in sync?
```

## How each tool reads it

| Tool | Reads | How to wire it up |
|---|---|---|
| Claude Code | `CLAUDE.md` in the project root | Copy `tools/CLAUDE.md` to the root as `CLAUDE.md`, and copy `AGENTS.md` beside it. It imports `@AGENTS.md`. |
| Codex / ChatGPT coding | `AGENTS.md` in the repo | Native. Put `AGENTS.md` in the repo root. |
| Gemini CLI | `GEMINI.md` in the project root | Copy `tools/GEMINI.md` to the root as `GEMINI.md`, and copy `AGENTS.md` beside it. It imports `@AGENTS.md`. |
| Google Antigravity | Rules / agent instructions | Paste `tools/antigravity-rules.md` into its global rules. Antigravity may also read `AGENTS.md` in the workspace; check its settings. |
| ChatGPT (chat app) | Custom instructions and Projects | Paste the two blocks in `tools/chatgpt-custom-instructions.md`. Free-text fields have a character limit, so they are short by design. |
| Claude.ai / Gemini app | Project knowledge or Gems | Upload `AGENTS.md` and `memory/*.md` as project files. |

Product behaviour changes often. Check each tool's current docs before relying on a file name.

## Daily use

1. Start a task in whichever AI fits (see `routing/roles.md`).
2. Tell it to read `AGENTS.md` and the relevant `skills/` file.
3. At the end, ask for a handoff note using `skills/handoff.md`. Save it in `logs/`.
4. When you make a lasting decision, add it to `memory/decisions.md`.

## Maintenance

- Change rules in `AGENTS.md` only. Adapters only point to it, so they never drift.
- Run `scripts/check.sh` after edits.
- Review `FORGOTTEN.md` monthly.
