# Persönliche Collections anzeigen

`projectx:enderchest/page/collections` · [Quellcode](../../../data/projectx/function/enderchest/page/collections.mcfunction) · [Funktionsübersicht](../../README.md)

Setzt Seitenzustand `8`, füllt das Menü grau und liest den persönlichen Wert von `px.cobblestone` nach `projectx:quarry count`. Fehlende Werte werden auf null initialisiert. Die Funktion lässt den Wert als Tooltip darstellen und setzt Zurück zur Fortschrittsübersicht in Fach `22`.

## Aufgerufen von

- [`enderchest/click_collections`](../click_collections.md)
- [`enderchest/watch`](../watch.md)

## Ruft auf

- [`enderchest/page/collection_cobblestone`](collection_cobblestone.md)
- [`enderchest/page/fill`](fill.md)
