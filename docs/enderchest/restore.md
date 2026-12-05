# Wiederherstellung einleiten

`projectx:enderchest/restore` · [Quellcode](../../data/projectx/function/enderchest/restore.mcfunction) · [Funktionsübersicht](../README.md)

Prüft den Menü-Tag und den Inhalt der Endertruhe. Wenn ein echtes Item im Menü liegt, leitet sie die Konfliktbehandlung ein. Andernfalls übergibt sie die Spieler-UUID aus `work.uuid` an das Wiederherstellungsmakro.

## Aufgerufen von

- [`enderchest/bank/enter`](bank/enter.md)
- [`enderchest/open`](open.md)
- [`enderchest/watch`](watch.md)

## Ruft auf

- [`enderchest/check_foreign`](check_foreign.md)
- [`enderchest/recover_conflict`](recover_conflict.md)
- [`enderchest/restore_player`](restore_player.md)
