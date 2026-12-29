gamemode adventure @a
function nameless:ch5/checkpoint
effect give @a minecraft:saturation 1 10 true
function nameless:fx/unfreeze
scoreboard players set #dk bz.var 0
scoreboard players set #noiseGrace bz.var 100
function nameless:ch5/noise_sync
scoreboard players set #heard bz.var 0
kill @e[type=armor_stand,tag=bz.runner]
function nameless:ch5/trail_reset
execute if score #step bz.state matches 2..3 run function nameless:fx/scares_dim
execute if score #step bz.state matches 4 run function nameless:ch5/chase_reset
