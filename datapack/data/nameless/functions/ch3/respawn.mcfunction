gamemode adventure @a
function nameless:ch3/checkpoint
effect give @a minecraft:saturation 1 10 true
function nameless:fx/unfreeze
scoreboard players set #dk bz.var 0
scoreboard players set #grace bz.var 140
execute if score #angel bz.var matches 1 run function nameless:ch3/spawn_angel
