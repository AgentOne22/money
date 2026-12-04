#!/bin/bash
# Nach Matt Pococks git-guardrails-claude-code (MIT). Normales "git push" ist erlaubt,
# weil Cloud-Sitzungen pushen müssen; zerstörerische Befehle werden blockiert.
COMMAND=$(jq -r '.tool_input.command // empty')
for pattern in "push --force" "push -f" "reset --hard" "git clean -f" "git branch -D" "git checkout \." "git restore \."; do
  if echo "$COMMAND" | grep -qE -- "$pattern"; then
    echo "BLOCKIERT: '$COMMAND' passt auf gefährliches Muster '$pattern'. Frag den Nutzer zuerst." >&2
    exit 2
  fi
done
exit 0
