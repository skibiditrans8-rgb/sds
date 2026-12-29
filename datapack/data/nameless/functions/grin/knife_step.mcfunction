tp @s ^ ^ ^0.95
scoreboard players add @s bz.life 1
execute at @s run particle minecraft:dust 0.9 0.05 0.9 1 ~ ~ ~ 0 0 0 0 1 force
execute at @s positioned ~ ~-1.1 ~ if entity @a[distance=..1.2] run function nameless:grin/knife_hit
execute at @s unless block ~ ~ ~ #nameless:passable run kill @s
execute if score @s bz.life matches 40.. run kill @s
