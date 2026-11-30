advancement revoke @s only projectx:open_enderchest
execute if score @s px.ec_page matches 5 run return 0
execute at @s if entity @s[tag=projectx.ender_menu] run function projectx:enderchest/restore
execute if entity @s[tag=projectx.ender_menu] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute at @s unless entity @e[type=minecraft:marker,tag=projectx.enderchest,distance=..7] run return 0
execute at @s anchored eyes positioned ^ ^ ^ anchored feet if function projectx:enderchest/target run function projectx:enderchest/start
