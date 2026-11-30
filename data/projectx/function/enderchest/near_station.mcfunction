execute at @e[type=minecraft:marker,tag=projectx.enderchest,distance=..6,sort=nearest,limit=1] if block ~ ~ ~ minecraft:ender_chest run return 1
return 0
