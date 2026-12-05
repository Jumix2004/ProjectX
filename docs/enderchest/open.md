# Auf das Öffnen einer Endertruhe reagieren

`projectx:enderchest/open` · [Quellcode](../../data/projectx/function/enderchest/open.mcfunction) · [Funktionsübersicht](../README.md)

Das Advancement `projectx:open_enderchest` ruft die Funktion als Spieler auf. Sie entzieht das Advancement, damit es erneut auslösen kann, beendet eine alte Banksitzung und versucht bei Bedarf, eine alte Menüsicherung wiederherzustellen. Ein laufender Wiederherstellungszustand (`5`), ein verbleibender Menü-Tag oder der Zuschauermodus verhindern eine neue Sitzung.

## Ruft auf

- [`enderchest/bank/exit`](bank/exit.md)
- [`enderchest/restore`](restore.md)
- [`enderchest/start`](start.md)

## Minecraft-Ressourcen

- [Advancement für Endertruhen](../../data/projectx/advancement/open_enderchest.json)
