scoreboard players set #mod bz.var 3
function nameless:util/rng
scoreboard players operation #jsv bz.var = #rng bz.var
scoreboard players add #jsv bz.var 1
execute if score #jsv bz.var = #jsLast bz.var run scoreboard players add #jsv bz.var 1
execute if score #jsv bz.var matches 4.. run scoreboard players set #jsv bz.var 1
scoreboard players operation #jsLast bz.var = #jsv bz.var
execute as @a[limit=1] at @s run function nameless:fx/js_go
