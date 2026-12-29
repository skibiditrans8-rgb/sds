tag @s add bz.fbdone
kill @e[type=minecraft:interaction,tag=bz.fbme]
particle minecraft:flame ~ ~ ~ 0.3 0.3 0.3 0.1 25 force
particle minecraft:smoke ~ ~ ~ 0.3 0.3 0.3 0.05 10 force
playsound minecraft:block.fire.extinguish hostile @a ~ ~ ~ 1.2 0.8
kill @s
