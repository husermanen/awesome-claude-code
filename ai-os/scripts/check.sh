#!/usr/bin/env bash
# Sanity check for the AI OS folder: required files present, adapters import AGENTS.md,
# and each ChatGPT custom-instruction block stays under a conservative length limit.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
status=0

required=(
  AGENTS.md
  README.md
  FORGOTTEN.md
  memory/profile.md
  memory/projects.md
  memory/decisions.md
  memory/glossary.md
  routing/roles.md
  skills/README.md
  skills/handoff.md
  skills/weekly-review.md
  policy/permissions.md
  tools/CLAUDE.md
  tools/GEMINI.md
  tools/antigravity-rules.md
  tools/chatgpt-custom-instructions.md
  logs/handoff-template.md
)

for f in "${required[@]}"; do
  if [[ ! -f "$ROOT/$f" ]]; then
    echo "MISSING: $f"
    status=1
  fi
done

# Adapters must import the shared rules, not fork them.
for adapter in tools/CLAUDE.md tools/GEMINI.md; do
  if [[ -f "$ROOT/$adapter" ]] && ! grep -q '@../AGENTS.md' "$ROOT/$adapter"; then
    echo "DRIFT RISK: $adapter does not import ../AGENTS.md"
    status=1
  fi
done

# Each fenced block in the ChatGPT file must stay under 1,500 characters.
chatgpt="$ROOT/tools/chatgpt-custom-instructions.md"
if [[ -f "$chatgpt" ]]; then
  block=""
  inblock=0
  idx=0
  while IFS= read -r line; do
    if [[ "$line" == '```' ]]; then
      if (( inblock )); then
        idx=$((idx + 1))
        chars=$(printf '%s' "$block" | wc -m)
        if (( chars > 1500 )); then
          echo "TOO LONG: ChatGPT block $idx is $chars characters (limit 1500)"
          status=1
        fi
        block=""
        inblock=0
      else
        inblock=1
      fi
    elif (( inblock )); then
      block+="$line"$'\n'
    fi
  done < "$chatgpt"
fi

if (( status == 0 )); then
  echo "OK: AI OS files present and adapters in sync."
fi
exit $status
