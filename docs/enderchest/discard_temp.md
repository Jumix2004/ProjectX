# Temporäre Truhenlore entfernen

`projectx:enderchest/discard_temp` · [Quellcode](../../data/projectx/function/enderchest/discard_temp.mcfunction) · [Funktionsübersicht](../README.md)

Leert den Inhalt der markierten Truhenlore im Umkreis von einem Block, bevor sie die Entität entfernt. So hinterlässt die Hilfslore keine Kopien der gesicherten Items. Der Rückgabewert `0` dient auch dem Fehlerpfad von `copy_saved`.

## Aufgerufen von

- [`enderchest/copy_saved`](copy_saved.md)
