scoreboard players set @s px.ec_page 8
function projectx:enderchest/page/fill {pane:"gray_stained_glass_pane"}
scoreboard players add @s px.cobblestone 0
execute store result storage projectx:quarry count int 1 run scoreboard players get @s px.cobblestone
function projectx:enderchest/page/collection_cobblestone with storage projectx:quarry
item replace entity @s enderchest.22 with minecraft:arrow[minecraft:custom_data={projectx_ender_menu:1b},minecraft:item_name={text:"Zurück"},minecraft:lore=[{text:"Zurück zu Fortschritt.",italic:false}]]
