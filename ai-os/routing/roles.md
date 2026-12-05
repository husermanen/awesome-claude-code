# Roles and routing

Default assignments. Change them as you learn what each tool does well. Keep the table current; it is what the AIs use to decide.

| Work type | Primary | Backup | Why |
|---|---|---|---|
| Coding in a repo, multi-file changes, tests | Claude Code | Codex | Agentic file editing with checks |
| Agent-driven IDE work, parallel agents, browser-verified UI | Google Antigravity | Claude Code | Built for agent-manager workflows in an IDE |
| Long-document reading, research across sources, Google Drive / Docs | Gemini | Claude | Workspace integration and long context |
| Drafting prose, editing, tone matching | Claude | ChatGPT | Careful editing and instruction-following |
| Quick Q&A, brainstorming, images, voice | ChatGPT | Gemini | Fast, broad, multimodal |
| Spreadsheets and data analysis | ChatGPT (Advanced Data Analysis) | Gemini in Sheets | Built-in execution for quick analysis |
| Final review of anything important | A different AI from the one that wrote it | Me | Catches blind spots |

## Handoff rules
1. Write a handoff note with `skills/handoff.md` before switching tools.
2. Put the handoff in `logs/YYYY-MM-DD-<topic>.md`.
3. The receiving AI reads `AGENTS.md`, the handoff note and the relevant project block, then confirms the next action before starting.
4. Don't ask two AIs to edit the same file at the same time. Use a branch or a separate folder.

## When to stop and ask me
- Two AIs disagree on a fact or a decision.
- The work would touch money, legal documents, other people or production systems.
- The task is outside every role above.
