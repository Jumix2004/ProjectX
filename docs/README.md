# ProjectX – Technische Dokumentation

Diese Übersicht führt zu allen 39 Minecraft-Funktionen des Datapacks. Jede Seite erklärt die Aufgabe der Funktion und verlinkt ihren Quellcode sowie die beteiligten Funktionen.

[Projektübersicht und Testanleitungen](../README.md)

[Storyentwurf mit dem Abschnitt „Der Weg zum Boss“](../ProjectX-Corruption.md)

## System

- [Scoreboards und Speicher initialisieren](system/load.md) · `load`
- [Laufende Systeme überwachen](system/tick.md) · `tick`

## Endertruhen-Menü und Sicherung

- [Nach abgelegten Spieler-Items suchen](enderchest/check_foreign.md) · `check_foreign`
- [Menü-Items außerhalb der Endertruhe entfernen](enderchest/cleanup.md) · `cleanup`
- [Zur Collection-Übersicht wechseln](enderchest/click_collections.md) · `click_collections`
- [Zur Hauptseite wechseln](enderchest/click_home.md) · `click_home`
- [Zur Fortschrittsübersicht wechseln](enderchest/click_progress.md) · `click_progress`
- [Zum Stammesshop wechseln](enderchest/click_shop.md) · `click_shop`
- [Gesicherte Items fachgenau kopieren](enderchest/copy_saved.md) · `copy_saved`
- [Temporäre Truhenlore entfernen](enderchest/discard_temp.md) · `discard_temp`
- [Alle Menüfächer prüfen](enderchest/full_menu.md) · `full_menu`
- [Auf das Öffnen einer Endertruhe reagieren](enderchest/open.md) · `open`
- [Abgelegtes Item während des Menüs schützen](enderchest/recover_conflict.md) · `recover_conflict`
- [Wiederherstellung einleiten](enderchest/restore.md) · `restore`
- [Sicherung eines Spielers zurückladen](enderchest/restore_player.md) · `restore_player`
- [Persönlichen Bestand sichern](enderchest/snapshot.md) · `snapshot`
- [Menüsicherung vorbereiten](enderchest/start.md) · `start`
- [Menüsitzung und Klicks auswerten](enderchest/watch.md) · `watch`

## Menüseiten

- [Cobblestone-Zähler im Tooltip darstellen](enderchest/page/collection_cobblestone.md) · `collection_cobblestone`
- [Persönliche Collections anzeigen](enderchest/page/collections.md) · `collections`
- [Menü mit Glasscheiben füllen](enderchest/page/fill.md) · `fill`
- [Hauptseite anzeigen](enderchest/page/home.md) · `home`
- [Fortschrittsübersicht anzeigen](enderchest/page/progress.md) · `progress`
- [Shop-Seite anzeigen](enderchest/page/shop.md) · `shop`

## Persönliche Bank

- [Persönliche Bank öffnen](enderchest/bank/enter.md) · `enter`
- [Banksitzung beenden](enderchest/bank/exit.md) · `exit`
- [Ein freies Lagerfach finden](enderchest/bank/move_reserved.md) · `move_reserved`
- [Item aus dem Pfeilfach verschieben](enderchest/bank/move_to.md) · `move_to`
- [Platz für den Zurück-Pfeil vorbereiten](enderchest/bank/prepare.md) · `prepare`
- [Menü-Items aus den Bankfächern entfernen](enderchest/bank/remove_buttons.md) · `remove_buttons`
- [Zurück-Pfeil setzen](enderchest/bank/show_back.md) · `show_back`
- [Banksitzung und Zurück-Pfeil überwachen](enderchest/bank/watch.md) · `watch`

## Steinbruch

- [Abbausignal auswerten](quarry/consume.md) · `consume`
- [Cobblestone nachwachsen lassen](quarry/cooldown.md) · `cooldown`
- [Abbau einem Spieler zuordnen](quarry/credit.md) · `credit`
- [Collection und Erfahrung erhöhen](quarry/reward.md) · `reward`
- [Steinbruch-Testblock einrichten](quarry/setup.md) · `setup`
- [Block und Marker setzen](quarry/setup_node.md) · `setup_node`
- [Abbau am Steinbruch erkennen](quarry/watch.md) · `watch`
