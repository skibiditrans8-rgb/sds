scoreboard players set #s12 bz.var 0
execute as @a[limit=1] at @s if predicate nameless:in_overworld run function nameless:ch12/near
scoreboard players set #mod bz.var 14
function nameless:util/rng
execute if score #tleft bz.var matches ..6000 if score #rng bz.var matches 0 run nameless fx @a glitch 14
