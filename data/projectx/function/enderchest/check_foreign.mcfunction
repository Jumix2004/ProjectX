data modify storage projectx:enderchest work.foreign set value []
data modify storage projectx:enderchest work.foreign set from entity @s EnderItems
data remove storage projectx:enderchest work.foreign[{components:{"minecraft:custom_data":{projectx_ender_menu:1b}}}]
execute if data storage projectx:enderchest work.foreign[0] run return 0
return 1
