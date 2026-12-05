# Nach abgelegten Spieler-Items suchen

`projectx:enderchest/check_foreign` · [Quellcode](../../data/projectx/function/enderchest/check_foreign.mcfunction) · [Funktionsübersicht](../README.md)

Kopiert die `EnderItems` nach `work.foreign` und entfernt aus der Kopie alle Einträge mit `projectx_ender_menu`. Gibt `0` zurück, wenn ein echtes Item übrig bleibt, sonst `1`.

## Aufgerufen von

- [`enderchest/restore`](restore.md)
- [`enderchest/watch`](watch.md)
