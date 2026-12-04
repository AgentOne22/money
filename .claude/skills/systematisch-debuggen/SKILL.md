---
name: systematisch-debuggen
description: Findet die eigentliche Ursache von Bugs, Fehlern und fehlschlagenden Tests, bevor etwas geändert wird. Verwenden bei jeder Fehlermeldung, jedem roten Test und unerwartetem Verhalten, besonders wenn ein erster Fix nicht gewirkt hat.
---

# Systematisch debuggen

Keine Korrektur ohne bekannte Ursache. Wer rät, flickt Symptome und baut neue Bugs.

## Phase 1 – Reproduzieren
- Lies die Fehlermeldung vollständig, mit Stacktrace, Datei und Zeile.
- Bring den Fehler zuverlässig hervor, am besten als fehlschlagenden Test (`npx vitest run tests/<datei>.test.js`).
- Prüf, was sich zuletzt geändert hat: `git diff`, `git log -5 --stat`.

## Phase 2 – Ursache eingrenzen
- Verfolge den falschen Wert rückwärts bis zu seinem Ursprung.
- Vergleiche mit einer funktionierenden Stelle im Code, die etwas Ähnliches tut.
- Formuliere genau eine Hypothese: „X ist die Ursache, weil Y.“

## Phase 3 – Hypothese testen
- Mach die kleinste mögliche Änderung, um genau diese Hypothese zu prüfen, eine Variable nach der anderen.
- Ist sie falsch, nimm die Änderung zurück und bilde eine neue Hypothese. Stapel keine Fixes übereinander.

## Phase 4 – Beheben
- Der reproduzierende Test muss vor dem Fix rot und danach grün sein.
- Lass danach die ganze Suite laufen (`npm test`).
- Wenn drei Fixes gescheitert sind: Halt an. Wahrscheinlich ist der Ansatz falsch, nicht das Detail. Sag dem Nutzer, was du weißt, und schlag eine Richtung vor.
