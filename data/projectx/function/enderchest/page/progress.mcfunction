scoreboard players set @s px.ec_page 3
function projectx:enderchest/page/fill {pane:"black_stained_glass_pane"}
item replace entity @s enderchest.13 with minecraft:book[minecraft:custom_data={projectx_ender_menu:1b},minecraft:item_name={text:"Fortschritt"},minecraft:lore=[{text:"Spieler-, Stammes- und Serverfortschritt folgen mit den ersten Zielen.",italic:false}]]
item replace entity @s enderchest.22 with minecraft:arrow[minecraft:custom_data={projectx_ender_menu:1b},minecraft:item_name={text:"Zurück"},minecraft:lore=[{text:"Kehrt zur Übersicht zurück.",italic:false}]]
