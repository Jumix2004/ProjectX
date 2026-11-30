$execute unless data storage projectx:enderchest backups[{uuid:$(uuid)}].items run return 0
function projectx:enderchest/cleanup
scoreboard players set @s px.ec_page 5
$execute store result score @s px.ec_refresh run function projectx:enderchest/copy_saved with storage projectx:enderchest backups[{uuid:$(uuid)}]
execute unless score @s px.ec_refresh matches 1 run return run tellraw @s {"text":"Die Bank konnte nicht vollständig geladen werden. Die Sicherung bleibt erhalten. Bitte melde dich bei der Spielleitung.","color":"red"}
$data remove storage projectx:enderchest backups[{uuid:$(uuid)}]
tag @s remove projectx.ender_menu
scoreboard players reset @s px.ec_page
