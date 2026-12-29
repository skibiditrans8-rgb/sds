tag @s add bz.fbdone
kill @e[type=minecraft:interaction,tag=bz.fbme]
particle minecraft:explosion_emitter ~ ~1.5 ~ 0 0 0 0 1 force
particle minecraft:flame ~ ~1.5 ~ 0.6 0.8 0.6 0.2 60 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 2 0.8
playsound minecraft:entity.wither.hurt hostile @a ~ ~ ~ 2 0.7
execute unless score #bSt bz.var matches 5..10 run function nameless:boss/fb_stun
kill @s
