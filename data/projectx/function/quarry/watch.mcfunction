scoreboard players add @s px.q_ticks 0
execute if score @s px.q_ticks matches 1.. run return run function projectx:quarry/cooldown
execute unless block ~ ~ ~ minecraft:air run return 0
# A qualifying block drop carries the miner's UUID, so nearby players get no credit.
scoreboard players set @s px.q_ticks 30
execute as @e[type=minecraft:item,distance=..1.5,sort=nearest,limit=1,nbt={Item:{id:"minecraft:paper",components:{"minecraft:custom_data":{projectx_quarry:1b}}}}] run function projectx:quarry/consume
