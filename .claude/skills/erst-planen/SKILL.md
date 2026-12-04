---
name: erst-planen
description: Klärt das Ziel und erstellt einen kurzen, prüfbaren Plan, bevor ein Feature oder eine größere Änderung umgesetzt wird. Verwenden bei neuen Features, Umbauten über mehrere Dateien oder Aufgaben mit mehreren sinnvollen Lösungswegen. Nicht für Einzeiler oder klar umrissene Kleinigkeiten.
---

# Erst planen

## 1. Verstehen (selbst recherchieren, nicht fragen)
- Lies `KONZEPT.md`, `REQUIREMENTS.md` und den betroffenen Code.
- Notiere deine Annahmen ausdrücklich.
- Gibt es mehrere Interpretationen, die zu deutlich verschiedenen Ergebnissen führen? Dann stell eine einzige Frage, mit Optionen und deiner Empfehlung. Sonst entscheide selbst und nenne die Annahme.

## 2. Plan schreiben
Pro Schritt eine Zeile im Format `Schritt → Prüfung`:
```
1. Parser für DKB-CSV in src/lib/import/dkb.js → Test mit Beispieldatei grün
2. Import-Dialog nutzt den Parser → Playwright: Datei hochladen, 3 Zeilen sichtbar
3. Gesamtsuite → npm test grün, svelte-check ohne Fehler
```
- Kleine Schritte, jeder mit eigener Prüfung.
- Nur, was verlangt ist. Extras landen höchstens als Vorschlag am Ende.
- Nimm die einfachste Lösung, die funktioniert. Wenn 50 Zeilen reichen, schreib keine 200.

## 3. Umsetzen
- Arbeite Schritt für Schritt und prüf jeden, bevor du weitergehst.
- Zeigt sich unterwegs, dass der Plan falsch ist, pass ihn an und sag es kurz.
- Zum Schluss: Skill `fertig-pruefen`.
