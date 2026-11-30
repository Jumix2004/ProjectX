execute if items entity @s enderchest.* *[minecraft:custom_data~{projectx_ender_menu:1b}] run function projectx:enderchest/bank/remove_buttons
function projectx:enderchest/cleanup
tag @s remove projectx.ender_bank
scoreboard players reset @s px.ec_page
