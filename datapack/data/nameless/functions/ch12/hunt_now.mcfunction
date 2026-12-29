scoreboard players set #huntT bz.var 0
scoreboard players set #mod bz.var 3000
function nameless:util/rng
scoreboard players operation #huntNext bz.var = #rng bz.var
scoreboard players add #huntNext bz.var 3600
execute if score #evW bz.var matches 1200.. run scoreboard players remove #evW bz.var 1200
execute unless score #cap bz.var matches 1..8 as @a[limit=1] at @s if predicate nameless:in_overworld run function nameless:m1/hunt_pick
