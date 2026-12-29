scoreboard players set #mod bz.var 100
function nameless:util/rng
execute if entity @a[distance=..4.2] run function nameless:grin/pick_close
execute unless entity @a[distance=..4.2] run function nameless:grin/pick_far
