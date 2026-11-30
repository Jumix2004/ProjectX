advancement revoke @s only projectx:interact_enderchest
execute if entity @s[gamemode=spectator] run return 0
execute unless function projectx:enderchest/nearby run return 0
scoreboard players set @s px.bank 0
scoreboard players enable @s px.bank
function projectx:enderchest/show_dialog {id:"projectx:enderchest"}
