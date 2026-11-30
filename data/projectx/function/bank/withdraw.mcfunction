execute if items entity @s weapon.mainhand * run return run tellraw @s {"text":"Deine Haupthand muss zum Entnehmen leer sein.","color":"red"}
$execute unless items entity @s enderchest.$(slot) * run return run tellraw @s {"text":"Dieses Fach ist leer.","color":"red"}
$execute store success score @s px.slot run item replace entity @s weapon.mainhand from entity @s enderchest.$(slot)
execute unless score @s px.slot matches 1 run return 0
$item replace entity @s enderchest.$(slot) with minecraft:air
tellraw @s {"text":"Stapel entnommen.","color":"green"}
