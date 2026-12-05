# Scoreboards und Speicher initialisieren

`projectx:load` · [Quellcode](../../data/projectx/function/load.mcfunction) · [Funktionsübersicht](../README.md)

Minecraft ruft die Funktion beim Laden des Datapacks und bei `/reload` über den Load-Tag auf. Sie legt die Ziele für Menüzustand, Verbindungsabbrüche, Todesfälle, temporäre Prüfergebnisse, Steinbruch-Countdown und Cobblestone-Collection an. Die Liste `backups` in `projectx:enderchest` wird nur angelegt, wenn sie fehlt.

## Minecraft-Ressourcen

- [Minecraft-Load-Tag](../../data/minecraft/tags/function/load.json)
