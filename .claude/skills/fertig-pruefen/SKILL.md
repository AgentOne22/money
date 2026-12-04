---
name: fertig-pruefen
description: Prüft Arbeit mit frischen Belegen, bevor sie als fertig, behoben oder bestanden gemeldet wird. Verwenden vor jeder Erfolgsmeldung, vor Commits, Pushes und PRs, und wenn ein Subagent "erledigt" meldet.
---

# Fertig prüfen

Grundregel: Keine Erfolgsmeldung ohne frischen Beleg aus diesem Arbeitsschritt.

## Ablauf
1. Benenne den Befehl, der die Behauptung beweist (Test, Typprüfung, Build, Aufruf der Funktion, Screenshot).
2. Führe ihn jetzt neu aus, auch wenn er vorhin schon lief.
3. Lies die vollständige Ausgabe und den Exit-Code, nicht nur die letzte Zeile.
4. Stimmt das Ergebnis mit der Behauptung überein? Erst dann meldest du Erfolg.
5. Melde: Befehl → Ergebnis. Was du nicht prüfen konntest, nennst du ausdrücklich und begründest es.

## Standard-Prüfungen in diesem Projekt
- `npm test`
- `npx svelte-check --threshold error`
- bei UI-Änderungen zusätzlich `npm run build` und die Seite per Playwright ansehen

## Warnsignale – dann ist nicht geprüft worden
- Formulierungen wie „sollte jetzt gehen“, „müsste passen“, „scheint zu laufen“
- „Fertig!“ oder „Perfekt!“, bevor ein Befehl gelaufen ist
- Einem Subagenten oder einer früheren Ausgabe glauben, ohne selbst nachzusehen
