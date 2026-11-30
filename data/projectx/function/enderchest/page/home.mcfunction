scoreboard players set @s px.ec_page 1
function projectx:enderchest/page/fill {pane:"gray_stained_glass_pane"}
item replace entity @s enderchest.11 with minecraft:gold_ingot[minecraft:custom_data={projectx_ender_menu:1b},minecraft:item_name={text:"Bank"},minecraft:lore=[{text:"Öffnet dein persönliches Lager.",italic:false}]]
item replace entity @s enderchest.13 with minecraft:emerald[minecraft:custom_data={projectx_ender_menu:1b},minecraft:item_name={text:"Stammesshop"},minecraft:lore=[{text:"Öffnet das Sortiment deines Stammes.",italic:false}]]
item replace entity @s enderchest.15 with minecraft:book[minecraft:custom_data={projectx_ender_menu:1b},minecraft:item_name={text:"Fortschritt"},minecraft:lore=[{text:"Öffnet deine Fortschrittsübersicht.",italic:false}]]
