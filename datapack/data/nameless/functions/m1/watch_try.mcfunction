scoreboard players set #wT bz.var 0
scoreboard players set #mod bz.var 2600
function nameless:util/rng
scoreboard players operation #wNext bz.var = #rng bz.var
scoreboard players add #wNext bz.var 1600
execute as @a[limit=1] at @s if predicate nameless:in_overworld run function nameless:fig/find_m1far
