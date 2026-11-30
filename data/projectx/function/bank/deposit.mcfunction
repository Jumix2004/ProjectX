execute unless items entity @s weapon.mainhand * run return run tellraw @s {"text":"Halte den einzulagernden Stapel in deiner Haupthand.","color":"red"}
$execute if items entity @s enderchest.$(slot) * run return run tellraw @s {"text":"Dieses Fach ist belegt.","color":"red"}
$execute store success score @s px.slot run item replace entity @s enderchest.$(slot) from entity @s weapon.mainhand
execute unless score @s px.slot matches 1 run return 0
item replace entity @s weapon.mainhand with minecraft:air
tellraw @s {"text":"Stapel eingelagert.","color":"green"}
