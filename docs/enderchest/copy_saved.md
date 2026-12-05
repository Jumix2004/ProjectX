# Gesicherte Items fachgenau kopieren

`projectx:enderchest/copy_saved` · [Quellcode](../../data/projectx/function/enderchest/copy_saved.mcfunction) · [Funktionsübersicht](../README.md)

Lädt die gesicherten Items in eine temporäre Truhenlore in Spielernähe. Sie vergleicht den geladenen Inhalt mit der Sicherung, kopiert alle 27 Fächer in die Endertruhe, entfernt die Lore und vergleicht die Endertruhe erneut mit der erwarteten Liste. Gibt bei Erfolg `1` zurück und sonst `0`.

## Aufgerufen von

- [`enderchest/restore_player`](restore_player.md)

## Ruft auf

- [`enderchest/discard_temp`](discard_temp.md)
