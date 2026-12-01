# Remove obsolete station entities when their chunks load.
execute as @e[type=minecraft:interaction,tag=projectx.enderchest] run kill @s
execute as @e[type=minecraft:marker,tag=projectx.enderchest] run kill @s
execute as @a[tag=projectx.ender_menu] at @s run function projectx:enderchest/watch
execute as @a[tag=projectx.ender_bank] at @s run function projectx:enderchest/bank/watch
execute as @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{projectx_ender_menu:1b}}}}] run kill @s
execute as @e[type=minecraft:marker,tag=projectx.quarry] at @s run function projectx:quarry/watch
