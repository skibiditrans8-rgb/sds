execute if score #js bz.var matches 1.. run function nameless:fx/js_end
title @a clear
title @a reset
nameless fx @a hidechat 100
scoreboard players set #c2 bz.var 2
execute if score #mild bz.var matches 1 if score #jsv bz.var matches 1..5 run scoreboard players set #jsv bz.var 7
execute if score #jsv bz.var matches 2 unless block ~ ~2 ~ #nameless:see_through run scoreboard players set #jsv bz.var 1
function nameless:fx/js_pick
execute if score #jsOk bz.var matches 0 if score #jsv bz.var matches 2..4 run scoreboard players set #jsv bz.var 1
execute if score #jsOk bz.var matches 0 run function nameless:fx/js_pick
execute if score #jsOk bz.var matches 0 unless score #mild bz.var matches 1 run scoreboard players set #jsv bz.var 6
execute if score #jsv bz.var matches 6 run scoreboard players set #jsOk bz.var 1
execute if score #jsOk bz.var matches 1 unless score #jsv bz.var matches 6 run tp @s ~ ~ ~ ~ 0
execute if score #jsOk bz.var matches 2 run tp @s ~ ~ ~ ~90 0
execute if score #jsOk bz.var matches 3 run tp @s ~ ~ ~ ~-90 0
execute if score #jsOk bz.var matches 4 run tp @s ~ ~ ~ ~180 0
execute at @s run function nameless:fx/js_go2
