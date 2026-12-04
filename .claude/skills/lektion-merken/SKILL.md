---
name: lektion-merken
description: Hält eine Korrektur des Nutzers dauerhaft fest, damit derselbe Fehler nicht wieder passiert. Verwenden, wenn der Nutzer sagt, dass etwas falsch, nervig oder nicht gewollt war, oder wenn er sich über das Verhalten von Claude beschwert.
---

# Lektion merken

1. Bestimme in einem Satz, was genau falsch war, als konkretes Verhalten, nicht als Gefühl.
   Schlecht: „Nutzer war unzufrieden.“ Gut: „Bericht geliefert, obwohl die Konfiguration eingebaut werden sollte.“
2. Formuliere die Regel so, dass man ihre Einhaltung prüfen kann. Keine Großbuchstaben, kein „IMMER“.
3. Trag sie in `CLAUDE.md` unter „Lektionen“ ein, als eine Zeile. Ist eine ähnliche Regel schon da, schärfst du diese, statt eine zweite zu schreiben.
4. Betrifft es die Person und nicht dieses Repo (Sprache, Ton, Vorlieben), speichere es zusätzlich im Memory, als Typ `feedback`.
5. Gilt die Regel immer und ist sie technisch prüfbar? Dann gehört sie in einen Hook in `.claude/settings.json`, nicht nur in die CLAUDE.md.
6. Wende die Korrektur sofort auf die aktuelle Aufgabe an. Das ist wichtiger als die Notiz.
