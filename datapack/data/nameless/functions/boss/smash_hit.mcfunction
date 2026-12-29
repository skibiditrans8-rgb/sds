scoreboard players set @s bz.mode 4
scoreboard players set @s bz.hm 25
playsound nameless:boss.hit hostile @a ~ ~ ~ 2.6 0.6
execute at @e[type=marker,tag=bz.smk] run playsound minecraft:block.campfire.crackle hostile @a ~ ~ ~ 1.6 0.6
execute at @e[type=marker,tag=bz.smk] run playsound minecraft:block.stone.break hostile @a ~ ~ ~ 1.4 0.7
execute at @e[type=marker,tag=bz.smk] run particle minecraft:soul_fire_flame ~ ~0.5 ~ 0.3 0.3 0.3 0.05 20 force
execute at @e[type=marker,tag=bz.smk] run particle minecraft:smoke ~ ~0.6 ~ 0.3 0.2 0.3 0.03 10 force
execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~1.2 ~0.6
