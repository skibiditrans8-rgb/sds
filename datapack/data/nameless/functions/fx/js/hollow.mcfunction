scoreboard players set #mod bz.var 3
function nameless:util/rng
scoreboard players operation #jsv bz.var = #rng bz.var
scoreboard players add #jsv bz.var 1
execute as @a[limit=1] at @s run function nameless:fx/js_go
