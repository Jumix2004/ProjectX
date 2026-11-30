$execute if data storage projectx:enderchest backups[{uuid:$(uuid)}] run return run tellraw @s {"text":"Die Bank hat noch eine offene Sicherung. Bitte melde dich bei der Spielleitung.","color":"red"}
execute unless data entity @s EnderItems run return run tellraw @s {"text":"Deine Endertruhendaten können gerade nicht gelesen werden.","color":"red"}
$data modify storage projectx:enderchest backups append value {uuid:$(uuid),items:[]}
$execute unless data storage projectx:enderchest backups[{uuid:$(uuid)}].items run return 0
$data modify storage projectx:enderchest backups[{uuid:$(uuid)}].items set from entity @s EnderItems
tag @s add projectx.ender_menu
scoreboard players set @s px.ec_leave 0
scoreboard players set @s px.ec_deaths 0
function projectx:enderchest/page/home
