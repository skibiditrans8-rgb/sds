execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
scoreboard players set @s bz.mode 3
scoreboard players set @s bz.hm 3
particle minecraft:soul_fire_flame ~ ~0.1 ~ 0.9 0.05 0.9 0.02 4 force
execute if score #bT bz.var matches ..8 run tp @s ~ 63.55 ~
execute if score #bT bz.var matches ..0 run function nameless:boss/leap_go
