# Item aus dem Pfeilfach verschieben

`projectx:enderchest/bank/move_to` · [Quellcode](../../../data/projectx/function/enderchest/bank/move_to.mcfunction) · [Funktionsübersicht](../../README.md)

Das Makro kopiert das Item aus Fach `26` in das als `slot` übergebene Lagerfach. Es leert das ursprüngliche Fach erst, wenn der Kopiervorgang laut `px.ec_refresh` erfolgreich war. Der Aufrufer wählt vorher ein freies Fach.

## Aufgerufen von

- [`enderchest/bank/move_reserved`](move_reserved.md)
