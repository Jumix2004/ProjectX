execute unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:ender_chest run return run tellraw @s {"text":"Wähle einen freien Block oder eine Endertruhe.","color":"red"}
execute if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:ender_chest
execute unless block ~ ~ ~ minecraft:ender_chest run return 0
execute unless entity @e[type=minecraft:interaction,tag=projectx.enderchest,distance=..0.1] run summon minecraft:interaction ~ ~ ~ {width:1.0f,height:0.9f,response:1b,Tags:["projectx.enderchest"]}
tellraw @s {"text":"ProjectX-Endertruhe eingerichtet.","color":"green"}
