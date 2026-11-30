execute if block ~ ~ ~ minecraft:ender_chest align xyz positioned ~0.5 ~ ~0.5 run return run function projectx:enderchest/registered
execute positioned ^ ^ ^0.125 if entity @s[distance=..6.5] run return run function projectx:enderchest/target
return 0
