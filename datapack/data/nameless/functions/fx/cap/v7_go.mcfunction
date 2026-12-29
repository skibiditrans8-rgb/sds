scoreboard players set #cap bz.var 2
scoreboard players set #capT bz.var 0
scoreboard players set #jsdmg bz.var 0
scoreboard players set #mod bz.var 2
function nameless:util/rng
execute if score #rng bz.var matches 0 run scoreboard players set #jsv bz.var 4
execute if score #rng bz.var matches 1 run scoreboard players set #jsv bz.var 2
execute as @a[limit=1] at @s run function nameless:fx/js_go
