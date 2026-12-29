function nameless:grin/clear
effect clear @a minecraft:darkness
scoreboard players set #step bz.state 1
scoreboard players set #t bz.state 0
scoreboard players set #t bz.state 260
function nameless:grin/spawn
title @a times 5 40 20
title @a subtitle {"text":"eli.player was not restored. Try again.","color":"gray","italic":true}
title @a title {"text":"admin:discOpen FAILED","color":"dark_red"}
nameless fx @a error 30
tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"again. remember me.","color":"light_purple"}]
