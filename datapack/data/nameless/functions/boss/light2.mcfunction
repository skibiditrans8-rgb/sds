scoreboard players set #br2 bz.var 1
execute in nameless:threshold run setblock -5 64 -8 minecraft:soul_campfire[lit=true]
execute as @a at @s run playsound nameless:world.lantern block @s ~ ~ ~ 1.0 0.8
execute in nameless:threshold run particle minecraft:soul_fire_flame -4.5 65 -7.5 0.2 0.4 0.2 0.05 30 force
effect give @a minecraft:regeneration 5 2 true
execute as @a[limit=1] at @s run particle minecraft:heart ~ ~1.6 ~ 0.4 0.3 0.4 0 6 force
function nameless:boss/stun
