#!/usr/bin/env bash
# Stop-Hook: Wenn Code geändert wurde, müssen die Tests grün sein, bevor Claude "fertig" sagen darf.
# Exit 2 blockiert das Beenden und gibt stderr an Claude zurück.
cd "${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel)}" || exit 0
changed=$( { git diff --name-only HEAD 2>/dev/null; git ls-files --others --exclude-standard 2>/dev/null; } \
  | grep -E '^(src|tests)/.*\.(js|ts|svelte)$' )
[ -z "$changed" ] && exit 0
if ! out=$(npx vitest run 2>&1); then
  echo "Tests schlagen fehl – nicht als fertig melden. Behebe das zuerst:" >&2
  echo "$out" | tail -40 >&2
  exit 2
fi
exit 0
