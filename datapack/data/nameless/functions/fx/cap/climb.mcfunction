execute unless score @s bz.climb matches 1 run function nameless:fx/cap/climb_start
scoreboard players set @s bz.mode 2
execute positioned ~-0.5 ~-30 ~-0.5 unless entity @a[dx=0,dy=60,dz=0] at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ^ ^ ^0.09 ~ 0
execute at @s run tp @s ~ ~0.17 ~
execute at @s if block ~ ~0.7 ~ #nameless:climb_break run setblock ~ ~0.7 ~ air destroy
execute at @s if block ~ ~1.7 ~ #nameless:climb_break run setblock ~ ~1.7 ~ air destroy
execute at @s if block ~ ~2.6 ~ #nameless:climb_break run setblock ~ ~2.6 ~ air destroy
scoreboard players add #rip bz.var 1
execute if score #rip bz.var matches 8.. at @s if entity @a[distance=..4] run function nameless:fx/cap/rip
execute if score #rip bz.var matches 8.. run scoreboard players set #rip bz.var 0
