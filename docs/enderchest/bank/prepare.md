# Platz für den Zurück-Pfeil vorbereiten

`projectx:enderchest/bank/prepare` · [Quellcode](../../../data/projectx/function/enderchest/bank/prepare.mcfunction) · [Funktionsübersicht](../../README.md)

Versucht einen belegten Slot `26` in ein freies Lagerfach zu verschieben. Bei freiem Slot setzt sie den Pfeil. Bleibt das Fach belegt, meldet sie eine volle Bank und setzt Seitenzustand `6`, damit die Überwachung später erneut prüfen kann.

## Aufgerufen von

- [`enderchest/bank/enter`](enter.md)
- [`enderchest/bank/watch`](watch.md)

## Ruft auf

- [`enderchest/bank/move_reserved`](move_reserved.md)
- [`enderchest/bank/show_back`](show_back.md)
