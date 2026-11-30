$execute store success score @s px.ec_refresh run item replace entity @s enderchest.$(slot) from entity @s enderchest.26
execute if score @s px.ec_refresh matches 1 run item replace entity @s enderchest.26 with minecraft:air
