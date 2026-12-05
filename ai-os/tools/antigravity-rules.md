# Google Antigravity: rules to paste

Paste this into Antigravity's global rules or workspace rules. If your version reads `AGENTS.md`, point it there as well.

```
Before starting a task, read AGENTS.md at the root of the ai-os folder, then memory/profile.md and the relevant skill in skills/.

- Follow the permission levels in policy/permissions.md. Stop and ask before anything marked "Approval required".
- Never write secrets, keys or passwords into files, logs or commits.
- Work on a feature branch. Don't push to main or merge without my approval.
- When you finish or need to stop, write a handoff note using skills/handoff.md.
- Report failed tests and skipped steps plainly.
```

Antigravity runs agents that can act across the editor and browser. Keep the Approval-required list as strict as you would for a person with your access.
