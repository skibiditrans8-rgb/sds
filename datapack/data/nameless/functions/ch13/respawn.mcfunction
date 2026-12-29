gamemode adventure @a
function nameless:ch13/checkpoint
effect give @a minecraft:saturation 1 10 true
function nameless:fx/unfreeze
scoreboard players set #dk bz.var 0
execute if score #step bz.state matches 1..2 run function nameless:ch13/reset_fight
