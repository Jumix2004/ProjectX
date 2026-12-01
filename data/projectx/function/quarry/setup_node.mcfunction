execute unless loaded ~ ~ ~ run return run tellraw @s {"text":"Lade zuerst den Chunk beim Steinbruch.","color":"red"}
execute unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cobblestone run return run tellraw @s {"text":"Der Steinbruchplatz ist belegt.","color":"red"}
execute unless entity @e[type=minecraft:marker,tag=projectx.quarry,distance=..0.1] run summon minecraft:marker ~ ~ ~ {Tags:["projectx.quarry"]}
setblock ~ ~ ~ minecraft:cobblestone
tellraw @s {"text":"Cobblestone-Testblock bei -2 56 10 eingerichtet.","color":"green"}
