execute if score @s px.ec_page matches 5 run return 0
execute if entity @s[scores={px.ec_leave=1..}] run return run function projectx:enderchest/restore
execute if entity @s[scores={px.ec_deaths=1..}] run return run function projectx:enderchest/restore
execute if entity @s[scores={px.ec_page=4}] run return run function projectx:enderchest/restore
execute unless function projectx:enderchest/near_station run return run function projectx:enderchest/restore
execute unless function projectx:enderchest/check_foreign run return run function projectx:enderchest/recover_conflict
execute if score @s px.ec_page matches 1 unless items entity @s enderchest.11 *[minecraft:custom_data~{projectx_ender_menu:1b}] run return run function projectx:enderchest/restore
execute if score @s px.ec_page matches 1 unless items entity @s enderchest.13 *[minecraft:custom_data~{projectx_ender_menu:1b}] run return run function projectx:enderchest/click_shop
execute if score @s px.ec_page matches 1 unless items entity @s enderchest.15 *[minecraft:custom_data~{projectx_ender_menu:1b}] run return run function projectx:enderchest/click_progress
execute if score @s px.ec_page matches 2..3 unless items entity @s enderchest.22 *[minecraft:custom_data~{projectx_ender_menu:1b}] run return run function projectx:enderchest/click_home
execute unless items entity @s player.cursor *[minecraft:custom_data~{projectx_ender_menu:1b}] unless items entity @s hotbar.* *[minecraft:custom_data~{projectx_ender_menu:1b}] unless items entity @s inventory.* *[minecraft:custom_data~{projectx_ender_menu:1b}] unless items entity @s weapon.offhand *[minecraft:custom_data~{projectx_ender_menu:1b}] if function projectx:enderchest/full_menu run return 0
function projectx:enderchest/cleanup
scoreboard players operation @s px.ec_refresh = @s px.ec_page
function projectx:enderchest/page/home
execute if score @s px.ec_refresh matches 2 run function projectx:enderchest/page/shop
execute if score @s px.ec_refresh matches 3 run function projectx:enderchest/page/progress
