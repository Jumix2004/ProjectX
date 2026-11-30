execute if items entity @s enderchest.26 * run function projectx:enderchest/bank/move_reserved
execute unless items entity @s enderchest.26 * run return run function projectx:enderchest/bank/show_back
execute unless score @s px.ec_page matches 6 run tellraw @s {"text":"Die Bank ist voll. Mache ein Fach frei, damit der Zurück-Pfeil erscheint.","color":"yellow"}
scoreboard players set @s px.ec_page 6
