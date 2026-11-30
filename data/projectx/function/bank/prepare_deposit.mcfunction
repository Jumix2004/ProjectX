scoreboard players remove @s px.slot 1
execute store result storage projectx:bank slot int 1 run scoreboard players get @s px.slot
function projectx:bank/deposit with storage projectx:bank
