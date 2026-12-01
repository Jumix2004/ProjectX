scoreboard players remove @s px.q_ticks 1
execute if score @s px.q_ticks matches 0 if block ~ ~ ~ minecraft:air run setblock ~ ~ ~ minecraft:cobblestone
