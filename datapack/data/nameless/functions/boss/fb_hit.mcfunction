tag @s add bz.fbdone
kill @e[type=minecraft:interaction,tag=bz.fbme]
function nameless:boss/hurt_fb
particle minecraft:flame ~ ~ ~ 0.4 0.4 0.4 0.15 40 force
particle minecraft:lava ~ ~ ~ 0.3 0.3 0.3 0 10 force
particle minecraft:explosion ~ ~ ~ 0.2 0.2 0.2 0 2 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1.6 1.1
kill @s
