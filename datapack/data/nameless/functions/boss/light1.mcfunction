scoreboard players set #br1 bz.var 1
execute in nameless:threshold run setblock -9 64 -3 minecraft:soul_campfire[lit=true]
execute as @a at @s run playsound nameless:world.lantern block @s ~ ~ ~ 1.0 0.8
execute in nameless:threshold run particle minecraft:soul_fire_flame -8.5 65 -2.5 0.2 0.4 0.2 0.05 30 force
effect give @a minecraft:regeneration 5 2 true
execute as @a[limit=1] at @s run particle minecraft:heart ~ ~1.6 ~ 0.4 0.3 0.4 0 6 force
function nameless:boss/stun
