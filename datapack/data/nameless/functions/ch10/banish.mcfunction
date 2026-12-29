execute as @e[type=armor_stand,tag=bz.rb,tag=bz.stalker] at @s run particle minecraft:smoke ~ ~1 ~ 0.3 0.8 0.3 0.02 30 force
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.stalker] run function nameless:rig/remove
scoreboard players set #stT bz.var 140
execute as @a at @s run playsound nameless:nameless.vanish hostile @s ~ ~ ~ 0.8 1.2
