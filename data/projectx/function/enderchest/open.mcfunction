advancement revoke @s only projectx:open_enderchest
execute if entity @s[tag=projectx.ender_bank] run function projectx:enderchest/bank/exit
execute if score @s px.ec_page matches 5 run return 0
execute at @s if entity @s[tag=projectx.ender_menu] run function projectx:enderchest/restore
execute if entity @s[tag=projectx.ender_menu] run return 0
execute if entity @s[gamemode=spectator] run return 0
function projectx:enderchest/start
