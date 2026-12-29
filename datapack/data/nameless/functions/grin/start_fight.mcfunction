bossbar add nameless:grin {"text":"The Hollow Grin","color":"light_purple"}
bossbar set nameless:grin color purple
bossbar set nameless:grin max 1200
bossbar set nameless:grin style notched_10
bossbar set nameless:grin players @a
function nameless:grin/bar
scoreboard players set #gMus bz.var 0
scoreboard players set #gFT bz.var 0
scoreboard players set #gSt bz.var 10
scoreboard players set #gT bz.var 0
