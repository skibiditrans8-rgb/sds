execute if score #gT bz.var matches 1 run scoreboard players set @s bz.mode 12
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.hm 3
execute if score #gT bz.var matches 1 run playsound minecraft:entity.warden.roar hostile @a ~ ~ ~ 3 0.8
execute if score #gT bz.var matches 1 run playsound minecraft:entity.enderman.scream hostile @a ~ ~ ~ 3 0.5
execute if score #gT bz.var matches 12 run execute at @s run nameless launch @a[distance=..10] 1.6 0.55
execute if score #gT bz.var matches 12 run effect give @a minecraft:darkness 4 0 true
execute if score #gT bz.var matches 12 run execute at @s run function nameless:grin/burst_small
execute if score #gT bz.var matches 12 at @s run particle minecraft:sonic_boom ~ ~2.5 ~ 1 0.6 1 0 2 force
execute if score #gT bz.var matches 18 at @s run particle minecraft:sonic_boom ~ ~2.5 ~ 1 0.6 1 0 2 force
execute if score #gT bz.var matches 24 at @s run particle minecraft:sonic_boom ~ ~2.5 ~ 1 0.6 1 0 2 force
execute if score #gT bz.var matches 46.. run function nameless:grin/to11
