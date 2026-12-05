# Menüsitzung und Klicks auswerten

`projectx:enderchest/watch` · [Quellcode](../../data/projectx/function/enderchest/watch.mcfunction) · [Funktionsübersicht](../README.md)

Läuft als Spieler mit `projectx.ender_menu`. Die Funktion prüft Wiederherstellungszustand, Verbindungsabbruch, Tod und fremde Items. Anhand der aktuellen Seite und eines fehlenden markierten Buttons erkennt sie Bank, Shop, Fortschritt, Collections oder Zurück. Wenn das Menü nach sonstigen Inventarbewegungen unvollständig ist, räumt sie Menü-Items auf und zeichnet die aktuelle Seite neu.

## Aufgerufen von

- [`tick`](../system/tick.md)

## Ruft auf

- [`enderchest/bank/enter`](bank/enter.md)
- [`enderchest/check_foreign`](check_foreign.md)
- [`enderchest/cleanup`](cleanup.md)
- [`enderchest/click_collections`](click_collections.md)
- [`enderchest/click_home`](click_home.md)
- [`enderchest/click_progress`](click_progress.md)
- [`enderchest/click_shop`](click_shop.md)
- [`enderchest/full_menu`](full_menu.md)
- [`enderchest/page/collections`](page/collections.md)
- [`enderchest/page/home`](page/home.md)
- [`enderchest/page/progress`](page/progress.md)
- [`enderchest/page/shop`](page/shop.md)
- [`enderchest/recover_conflict`](recover_conflict.md)
- [`enderchest/restore`](restore.md)
