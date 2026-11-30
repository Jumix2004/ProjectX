# Load the saved item data into a temporary vanilla container for lossless slot copies.
$summon minecraft:chest_minecart ~ ~ ~ {Tags:["projectx.ender_temp"],NoGravity:1b,Items:$(items)}
execute unless entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] run return 0
$data modify storage projectx:enderchest work.expected set value $(items)
execute if data storage projectx:enderchest work.expected[0] unless data entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] Items[0] run return run function projectx:enderchest/discard_temp
execute store success score @s px.ec_refresh run data modify storage projectx:enderchest work.expected set from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] Items
execute if score @s px.ec_refresh matches 1 run return run function projectx:enderchest/discard_temp
item replace entity @s enderchest.0 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.0
item replace entity @s enderchest.1 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.1
item replace entity @s enderchest.2 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.2
item replace entity @s enderchest.3 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.3
item replace entity @s enderchest.4 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.4
item replace entity @s enderchest.5 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.5
item replace entity @s enderchest.6 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.6
item replace entity @s enderchest.7 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.7
item replace entity @s enderchest.8 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.8
item replace entity @s enderchest.9 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.9
item replace entity @s enderchest.10 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.10
item replace entity @s enderchest.11 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.11
item replace entity @s enderchest.12 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.12
item replace entity @s enderchest.13 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.13
item replace entity @s enderchest.14 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.14
item replace entity @s enderchest.15 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.15
item replace entity @s enderchest.16 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.16
item replace entity @s enderchest.17 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.17
item replace entity @s enderchest.18 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.18
item replace entity @s enderchest.19 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.19
item replace entity @s enderchest.20 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.20
item replace entity @s enderchest.21 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.21
item replace entity @s enderchest.22 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.22
item replace entity @s enderchest.23 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.23
item replace entity @s enderchest.24 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.24
item replace entity @s enderchest.25 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.25
item replace entity @s enderchest.26 from entity @e[type=minecraft:chest_minecart,tag=projectx.ender_temp,distance=..1,limit=1] container.26
function projectx:enderchest/discard_temp
execute unless data entity @s EnderItems run return 0
execute store success score @s px.ec_refresh run data modify storage projectx:enderchest work.expected set from entity @s EnderItems
execute if score @s px.ec_refresh matches 1 run return 0
return 1
