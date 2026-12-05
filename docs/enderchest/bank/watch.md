# Banksitzung und Zurück-Pfeil überwachen

`projectx:enderchest/bank/watch` · [Quellcode](../../../data/projectx/function/enderchest/bank/watch.mcfunction) · [Funktionsübersicht](../../README.md)

Beendet die Banksitzung nach einem erfassten Verbindungsabbruch oder Tod. Bei voller Bank prüft sie auf freien Platz. Wenn der Pfeil aus Fach `26` entfernt wurde, räumt sie Menü-Items auf und bereitet den Pfeil bei einem echten Item im Fach erneut vor. Bei leerem Fach beendet sie die Bank und startet die Hauptseite.

## Aufgerufen von

- [`tick`](../../system/tick.md)

## Ruft auf

- [`enderchest/bank/exit`](exit.md)
- [`enderchest/bank/prepare`](prepare.md)
- [`enderchest/bank/remove_buttons`](remove_buttons.md)
- [`enderchest/cleanup`](../cleanup.md)
- [`enderchest/start`](../start.md)
