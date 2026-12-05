# Skill: handoff

**Purpose:** Save enough state that another session or AI can continue without asking you to repeat yourself.

**When to use:** Before switching tools, ending a long session, or when the context window is getting full.

**Inputs:** The task, and any files or links involved.

**Steps:**
1. Restate the goal in one sentence.
2. List what is done, with file paths or links.
3. List what is not done, in order.
4. List open questions. Mark the ones that need me.
5. List decisions made in this session. For each durable one, propose it to me and ask whether to record it. Add it to `memory/decisions.md` only after I say yes.
6. For secrets and approvals, record only the data category and where it is stored, for example "API key: password manager". Never include secret values, names, email addresses, account numbers or other personal identifiers.
7. Write the next action as one concrete step.
8. Save the note to `logs/YYYY-MM-DD-<topic>.md` using `logs/handoff-template.md`.

**Output:** The filled-in handoff note and the file path.

**Done when:** A reader with no other context could start the next step.

**Approval required at:** Step 5, before any change to `memory/decisions.md`.
