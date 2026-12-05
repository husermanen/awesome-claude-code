#!/usr/bin/env bash
# Checks the AI OS source folder, and optionally a project's copies of it.
#   bash ai-os/scripts/check.sh              # source only
#   bash ai-os/scripts/check.sh <project>    # source + project copies
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PROJECT="${1:-}"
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
  tools/codex-AGENTS.md
  tools/antigravity-rules.md
  tools/chatgpt-custom-instructions.md
  logs/handoff-template.md
  logs/.gitignore
)

for f in "${required[@]}"; do
  if [[ ! -f "$ROOT/$f" ]]; then
    echo "MISSING: $f"
    status=1
  fi
done

# Adapters must import the shared rules as a whole line, not fork them.
for adapter in tools/CLAUDE.md tools/GEMINI.md; do
  if [[ -f "$ROOT/$adapter" ]] && ! grep -Fxq '@ai-os/AGENTS.md' "$ROOT/$adapter"; then
    echo "DRIFT RISK: $adapter does not contain the line @ai-os/AGENTS.md"
    status=1
  fi
done

# Each fenced block in the ChatGPT file must stay under 1,500 characters.
# The last line is processed even without a trailing newline.
chatgpt="$ROOT/tools/chatgpt-custom-instructions.md"
if [[ -f "$chatgpt" ]]; then
  block=""
  inblock=0
  idx=0
  while IFS= read -r line || [[ -n "$line" ]]; do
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

# Optional: compare a project's copies with the source.
if [[ -n "$PROJECT" ]]; then
  if [[ ! -d "$PROJECT/ai-os" ]]; then
    echo "NO COPY: $PROJECT/ai-os does not exist"
    status=1
  else
    if ! diff -rq --exclude=logs "$ROOT" "$PROJECT/ai-os" > /dev/null 2>&1; then
      echo "OUT OF SYNC: $PROJECT/ai-os differs from the source (logs/ excluded):"
      diff -rq --exclude=logs "$ROOT" "$PROJECT/ai-os" || true
      status=1
    fi
  fi

  # Project-root adapters must match their templates.
  declare -A root_copies=(
    [CLAUDE.md]=tools/CLAUDE.md
    [GEMINI.md]=tools/GEMINI.md
    [AGENTS.md]=tools/codex-AGENTS.md
  )
  for dest in "${!root_copies[@]}"; do
    src="$ROOT/${root_copies[$dest]}"
    if [[ ! -f "$PROJECT/$dest" ]]; then
      echo "MISSING IN PROJECT: $dest"
      status=1
    elif ! cmp -s "$src" "$PROJECT/$dest"; then
      echo "OUT OF SYNC: $dest differs from ${root_copies[$dest]}"
      status=1
    fi
  done
fi

if (( status == 0 )); then
  if [[ -n "$PROJECT" ]]; then
    echo "OK: source files pass and the project copies match the source."
  else
    echo "OK: source files pass. Project copies were not checked (pass a project path to check them)."
  fi
fi
exit $status
