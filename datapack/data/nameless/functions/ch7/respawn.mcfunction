gamemode adventure @a
function nameless:ch7/checkpoint
effect give @a minecraft:saturation 1 10 true
function nameless:fx/unfreeze
scoreboard players set #dk bz.var 0
execute if score #step bz.state matches 3..5 run function nameless:ch7/redo_end
