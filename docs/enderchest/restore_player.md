# Sicherung eines Spielers zurückladen

`projectx:enderchest/restore_player` · [Quellcode](../../data/projectx/function/enderchest/restore_player.mcfunction) · [Funktionsübersicht](../README.md)

Sucht den Eintrag unter `backups` zur übergebenen UUID. Setzt Seitenzustand `5` und ruft `copy_saved` mit der Items-Liste auf. Bei einem Fehler meldet die Funktion das Problem und behält die Sicherung. Bei Erfolg entfernt sie den Eintrag, den Menü-Tag und den Seitenwert.

## Aufgerufen von

- [`enderchest/restore`](restore.md)

## Ruft auf

- [`enderchest/cleanup`](cleanup.md)
- [`enderchest/copy_saved`](copy_saved.md)
