execute if entity @s[scores={px.ec_leave=1..}] run return run function projectx:enderchest/bank/exit
execute if entity @s[scores={px.ec_deaths=1..}] run return run function projectx:enderchest/bank/exit
execute if score @s px.ec_page matches 6 run return run function projectx:enderchest/bank/prepare
execute if items entity @s enderchest.26 *[minecraft:custom_data~{projectx_ender_menu:1b}] run return 0
function projectx:enderchest/bank/remove_buttons
function projectx:enderchest/cleanup
execute if items entity @s enderchest.26 * run return run function projectx:enderchest/bank/prepare
function projectx:enderchest/bank/exit
function projectx:enderchest/start
