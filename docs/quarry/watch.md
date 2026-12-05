# Abbau am Steinbruch erkennen

`projectx:quarry/watch` · [Quellcode](../../data/projectx/function/quarry/watch.mcfunction) · [Funktionsübersicht](../README.md)

Läuft als Steinbruchmarker an dessen Position. Bei aktivem Countdown übergibt die Funktion an `cooldown`. Sobald an der Position Luft ist, startet sie 30 Ticks Wartezeit und sucht im Umkreis von 1,5 Blöcken das nächste Papier mit der Steinbruchmarkierung.

## Aufgerufen von

- [`tick`](../system/tick.md)

## Ruft auf

- [`quarry/consume`](consume.md)
- [`quarry/cooldown`](cooldown.md)
