scoreboard players set #mod bz.var 3
function nameless:util/rng
execute if score #rng bz.var matches 0 as @a[limit=1] at @s run function nameless:fx/gm_play
execute if score #rng bz.var matches 1.. run scoreboard players set #gmT bz.var 4200
