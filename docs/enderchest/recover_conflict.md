# Abgelegtes Item während des Menüs schützen

`projectx:enderchest/recover_conflict` · [Quellcode](../../data/projectx/function/enderchest/recover_conflict.mcfunction) · [Funktionsübersicht](../README.md)

Wechselt auf Seitenzustand `4` und bittet den Spieler einmal um die Entnahme des abgelegten Items. Die Tick-Überwachung versucht danach weiter, den Bestand wiederherzustellen. Menü-Items werden währenddessen vom Cursor und aus dem Spielerinventar entfernt.

## Aufgerufen von

- [`enderchest/restore`](restore.md)
- [`enderchest/watch`](watch.md)

## Ruft auf

- [`enderchest/cleanup`](cleanup.md)
