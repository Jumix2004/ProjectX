execute unless score @s px.ec_page matches 4 run tellraw @s {"text":"Bitte nimm das abgelegte Item aus der Endertruhe. Danach öffnet sich dein persönliches Lager.","color":"yellow"}
scoreboard players set @s px.ec_page 4
function projectx:enderchest/cleanup
