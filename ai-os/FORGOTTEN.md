# What's probably missing

Things people often forget when they set up several AIs. Ordered by how much they usually hurt. Tick them off as you fill them in.

## Highest priority
- [ ] **Data policy per tool.** Check whether each product trains on your inputs by default, and how to opt out. Record the answer in `policy/permissions.md`. Use team or enterprise accounts for client data.
- [ ] **Secrets inventory.** List every API key, token and OAuth connection, where it lives, its scope, and when it expires. Rotate anything that has ever been pasted into a chat.
- [ ] **Approval rules for actions, not just answers.** Decide which actions need your yes in each tool, especially email, calendar, payments and git pushes. Check the auto-approve or "always allow" settings in each tool.
- [ ] **Backups of the AI OS itself.** It's only useful if it's safe. Keep the source in git (private repo), and export the ChatGPT and Gemini project files periodically. Handoff notes in `ai-os/logs/` are git-ignored, so back them up separately.

## Important
- [ ] **Connector inventory.** List each AI's connections (Gmail, Drive, GitHub, Notion, Slack, bank, etc.) and remove the ones you no longer use.
- [ ] **Drift check.** Each project holds a copy of `ai-os/`, and each AI has its own memory and custom instructions. Run `scripts/check.sh <project>` to compare project copies with the source. It can't check pasted rules (Antigravity, Gemini fallback) or app settings, so recopy and review those by hand after each change.
- [ ] **Cost and usage limits.** Note each subscription's limits and which tool you use when you hit them. Set spending caps on API keys.
- [ ] **Kill switch and owner.** Know how to stop a running agent in each tool, and who you would tell if one did something wrong.
- [ ] **Logs of what agents did.** Keep handoff notes (done) and also a record of external actions taken by agents: sent, posted, changed, paid.

## Useful
- [ ] **Evaluation set.** Write 10 real tasks with known good answers. Run them when you change a rule or switch tools. This shows whether a change helped.
- [ ] **Memory hygiene.** Schedule a monthly pass to delete stale facts from each AI's memory. Stale memory causes more errors than missing memory.
- [ ] **Personal and client boundaries.** Decide which data each AI may see. Put that rule in `profile.md` and `policy/permissions.md`.
- [ ] **Accessibility and language.** Set your preferred language and reading level in each tool.
- [ ] **Exit plan.** Know how to export each tool's chats and files if you cancel.
- [ ] **Research and verification habit.** Decide when a second AI must check an answer (legal, medical, financial, anything published).
- [ ] **Naming and folder conventions.** Pick one naming scheme for files and handoffs so every AI can find things.
- [ ] **Onboarding for a new tool.** A short checklist: read `README.md`, wire the adapter, run `scripts/check.sh`, do one test task.

## Questions for you
These need your answers before the files are complete:
1. Which of these are for client or third-party data?
2. Do you want any AI to send email or post on your behalf? If yes, under what conditions?
3. Which connectors should be off by default?
