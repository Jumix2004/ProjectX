execute unless entity @s[tag=projectx.ender_menu] run return 0
execute unless function projectx:enderchest/check_foreign run return run function projectx:enderchest/recover_conflict
data modify storage projectx:enderchest work.uuid set from entity @s UUID
function projectx:enderchest/restore_player with storage projectx:enderchest work
