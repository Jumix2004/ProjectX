function projectx:enderchest/restore
execute if entity @s[tag=projectx.ender_menu] run return 0
tag @s add projectx.ender_bank
function projectx:enderchest/bank/prepare
