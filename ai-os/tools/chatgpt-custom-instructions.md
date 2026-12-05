# ChatGPT adapter: custom instructions and Projects

ChatGPT's custom-instruction fields have a character limit. The check script uses 1,500 characters per block, which is conservative. Confirm the current limit in the app.

## Custom instructions

Open Settings → Personalization → Custom instructions. Labels change, so check the current ones. If you see one field called "ChatGPT instructions", paste Block 1 and Block 2 into it, one after the other with a blank line between. If you see two fields, paste Block 1 into the "about you" field and Block 2 into the "how to respond" field.

### Block 1: about me
```
I'm <name>. I work on <main work>. Active projects: <one line each>.
I already know: <basics I don't need explained>.
Never ask me for or store passwords, keys, or client personal data.
```

### Block 2: how to respond
```
Be direct. Lead with the answer, then the reasoning. No filler or recap.
Say what you're unsure about. Cite sources for recent facts, prices, laws or people.
If a request is ambiguous in a way that changes the answer, ask one question first.
For coding or multi-file work, suggest Claude Code or Codex.
```

## Projects, for longer context

Create a ChatGPT Project and upload these files from `ai-os/`:
- `AGENTS.md`
- `policy/permissions.md`
- `routing/roles.md`
- every file in `skills/`
- every file in `memory/`

Uploads are not live links. If you change the source, upload the changed file again. Then tell the chat: "Follow AGENTS.md in this project, and use the policy, routing and skills files it references."
