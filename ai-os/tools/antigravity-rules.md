# Google Antigravity: rules to paste

Setup: copy the whole `ai-os/` folder into the workspace root, so it sits at `<workspace>/ai-os/`. Then paste the block below into Antigravity's global or workspace rules.

Antigravity does not import files. The rule tells the agent to open them. Check in your version that it actually reads `ai-os/AGENTS.md` at the start of a task.

```
Before starting a task, open ai-os/AGENTS.md and follow it, including the files it references under ai-os/. Then open ai-os/memory/profile.md and the relevant skill in ai-os/skills/.

- Follow the permission levels in ai-os/policy/permissions.md. Stop and ask before anything marked "Approval required".
- Never write secrets, keys or passwords into files, logs or commits.
- Work on a feature branch. Don't push to main or merge without my approval.
- When you finish or need to stop, write a handoff note using ai-os/skills/handoff.md.
- Report failed tests and skipped steps plainly.
```

Antigravity runs agents that can act across the editor and browser. Keep the approval-required list as strict as you would for a person with your access. Rules pasted here are not checked by `scripts/check.sh`, so recheck them after any change to the source.
