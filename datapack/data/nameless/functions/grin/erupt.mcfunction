execute if score #gT bz.var matches 1 run scoreboard players set @s bz.mode 12
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.hm 3
execute if score #gT bz.var matches 1 run playsound minecraft:entity.evoker.prepare_attack hostile @a ~ ~ ~ 2.4 0.6
execute if score #gT bz.var matches 1 run kill @e[type=marker,tag=bz.er]
execute if score #gT bz.var matches 1 run execute at @a[limit=1,sort=nearest] run function nameless:grin/marks
execute if score #gT bz.var matches 2 at @e[type=marker,tag=bz.er] run particle minecraft:dust 0.9 0.05 0.9 2 ~ ~0.2 ~ 0.6 0.05 0.6 0 14 force
execute if score #gT bz.var matches 5 at @e[type=marker,tag=bz.er] run particle minecraft:dust 0.9 0.05 0.9 2 ~ ~0.2 ~ 0.6 0.05 0.6 0 14 force
execute if score #gT bz.var matches 8 at @e[type=marker,tag=bz.er] run particle minecraft:dust 0.9 0.05 0.9 2 ~ ~0.2 ~ 0.6 0.05 0.6 0 14 force
execute if score #gT bz.var matches 11 at @e[type=marker,tag=bz.er] run particle minecraft:dust 0.9 0.05 0.9 2 ~ ~0.2 ~ 0.6 0.05 0.6 0 14 force
execute if score #gT bz.var matches 14 at @e[type=marker,tag=bz.er] run particle minecraft:dust 0.9 0.05 0.9 2 ~ ~0.2 ~ 0.6 0.05 0.6 0 14 force
execute if score #gT bz.var matches 17 at @e[type=marker,tag=bz.er] run particle minecraft:dust 0.9 0.05 0.9 2 ~ ~0.2 ~ 0.6 0.05 0.6 0 14 force
execute if score #gT bz.var matches 20 at @e[type=marker,tag=bz.er] run particle minecraft:dust 0.9 0.05 0.9 2 ~ ~0.2 ~ 0.6 0.05 0.6 0 14 force
execute if score #gT bz.var matches 23 at @e[type=marker,tag=bz.er] run particle minecraft:dust 0.9 0.05 0.9 2 ~ ~0.2 ~ 0.6 0.05 0.6 0 14 force
execute if score #gT bz.var matches 24 at @e[type=marker,tag=bz.er] run function nameless:grin/erupt_one
execute if score #gT bz.var matches 25 run kill @e[type=marker,tag=bz.er]
execute if score #gT bz.var matches 36.. run function nameless:grin/to11
