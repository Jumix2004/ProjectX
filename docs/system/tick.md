# Laufende Systeme überwachen

`projectx:tick` · [Quellcode](../../data/projectx/function/tick.mcfunction) · [Funktionsübersicht](../README.md)

Der Tick-Tag ruft diese Funktion in jedem Spieltick auf. Sie überwacht Spieler mit offener Menü- oder Banksitzung sowie geladene Steinbruchmarker. Außerdem entfernt sie geladene Interaktionsentitäten und Marker der alten Endertruhen-Stationen sowie gedroppte Items mit der Menümarkierung.

## Ruft auf

- [`enderchest/bank/watch`](../enderchest/bank/watch.md)
- [`enderchest/watch`](../enderchest/watch.md)
- [`quarry/watch`](../quarry/watch.md)

## Minecraft-Ressourcen

- [Minecraft-Tick-Tag](../../data/minecraft/tags/function/tick.json)
