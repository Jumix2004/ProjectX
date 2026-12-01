scoreboard objectives add px.ec_page dummy
scoreboard objectives add px.ec_leave minecraft.custom:minecraft.leave_game
scoreboard objectives add px.ec_deaths deathCount
execute unless data storage projectx:enderchest backups run data modify storage projectx:enderchest backups set value []
scoreboard objectives add px.ec_refresh dummy
scoreboard objectives add px.q_ticks dummy
scoreboard objectives add px.cobblestone dummy {"text":"Cobblestone-Collection"}
