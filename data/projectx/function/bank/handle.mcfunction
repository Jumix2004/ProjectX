scoreboard players operation @s px.slot = @s px.bank
scoreboard players set @s px.bank 0
execute if entity @s[gamemode=spectator] run return 0
execute unless function projectx:enderchest/nearby run return run tellraw @s {"text":"Öffne die Endertruhe erneut, um die Bank zu benutzen.","color":"red"}
scoreboard players enable @s px.bank
execute if score @s px.slot matches 1..9 run return run function projectx:bank/prepare_deposit
execute if score @s px.slot matches -9..-1 run return run function projectx:bank/prepare_withdraw
