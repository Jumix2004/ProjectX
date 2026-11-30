execute as @e[type=minecraft:interaction,tag=projectx.enderchest] at @s run function projectx:enderchest/migrate_station
execute as @a[tag=projectx.ender_menu] at @s run function projectx:enderchest/watch
execute as @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{projectx_ender_menu:1b}}}}] run kill @s
