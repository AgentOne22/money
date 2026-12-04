#!/usr/bin/env bash
# Installiert das globale Claude-Setup auf deinem eigenen Rechner nach ~/.claude
# Vorhandene Dateien werden vorher als *.bak gesichert.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/.." && pwd)"
mkdir -p ~/.claude/skills
for f in CLAUDE.md soul.md; do
  [ -f ~/.claude/$f ] && cp ~/.claude/$f ~/.claude/$f.bak
  cp "$here/global/$f" ~/.claude/$f
done
if [ -f ~/.claude/settings.json ]; then
  echo "~/.claude/settings.json existiert schon – nicht überschrieben. Vorlage: $here/global/settings.json"
else
  cp "$here/global/settings.json" ~/.claude/settings.json
fi
# Projekt-Skills auch global verfügbar machen
cp -r "$repo/.claude/skills/." ~/.claude/skills/
echo "Fertig. Installiert: ~/.claude/CLAUDE.md, ~/.claude/soul.md, Skills: $(ls "$repo/.claude/skills" | tr '\n' ' ')"
echo "Plugins danach in Claude Code eingeben – siehe $here/global/plugins-install.txt"
