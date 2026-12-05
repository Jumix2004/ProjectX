# Persönlichen Bestand sichern

`projectx:enderchest/snapshot` · [Quellcode](../../data/projectx/function/enderchest/snapshot.mcfunction) · [Funktionsübersicht](../README.md)

Erstellt anhand der UUID eine Sicherung der `EnderItems` im Weltspeicher. Eine bestehende Sicherung oder nicht lesbare Truhendaten führen zu einer Meldung und einem Abbruch. Danach markiert die Funktion den Spieler mit `projectx.ender_menu`, setzt die Zähler für Verlassen und Tod zurück und lädt die Hauptseite.

## Aufgerufen von

- [`enderchest/start`](start.md)

## Ruft auf

- [`enderchest/page/home`](page/home.md)
