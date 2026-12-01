data remove storage projectx:quarry miner
data modify storage projectx:quarry miner set from entity @s Item.components."minecraft:custom_data".miner
execute if data storage projectx:quarry miner run function projectx:quarry/credit with storage projectx:quarry
kill @s
