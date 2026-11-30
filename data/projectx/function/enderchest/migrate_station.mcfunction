execute if block ~ ~ ~ minecraft:ender_chest unless entity @e[type=minecraft:marker,tag=projectx.enderchest,distance=..0.1] run summon minecraft:marker ~ ~ ~ {Tags:["projectx.enderchest"]}
kill @s
