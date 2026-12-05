# Ein freies Lagerfach finden

`projectx:enderchest/bank/move_reserved` · [Quellcode](../../../data/projectx/function/enderchest/bank/move_reserved.mcfunction) · [Funktionsübersicht](../../README.md)

Prüft die Lagerfächer `0` bis `25` in aufsteigender Reihenfolge und übergibt das erste freie Fach an `move_to`. Sind alle belegt, gibt die Funktion `0` zurück und belässt das Item im reservierten Fach.

## Aufgerufen von

- [`enderchest/bank/prepare`](prepare.md)

## Ruft auf

- [`enderchest/bank/move_to`](move_to.md)
