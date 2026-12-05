# Abbausignal auswerten

`projectx:quarry/consume` · [Quellcode](../../data/projectx/function/quarry/consume.mcfunction) · [Funktionsübersicht](../README.md)

Läuft als markierte Papier-Item-Entität. Sie leert den alten Wert `miner` im Speicher `projectx:quarry`, liest die UUID vom Papier und ruft bei vorhandener UUID die Zuordnung auf. Anschließend entfernt sie die Signal-Entität.

## Aufgerufen von

- [`quarry/watch`](watch.md)

## Ruft auf

- [`quarry/credit`](credit.md)

## Minecraft-Ressourcen

- [Cobblestone-Loot-Tabelle](../../data/minecraft/loot_table/blocks/cobblestone.json)
