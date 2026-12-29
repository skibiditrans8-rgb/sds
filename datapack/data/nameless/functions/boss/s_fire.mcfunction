execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
scoreboard players set @s bz.mode 12
scoreboard players set @s bz.hm 3
execute at @s positioned ^ ^2.4 ^0.9 run particle minecraft:flame ~ ~ ~ 0.2 0.2 0.2 0.04 4 force
execute at @s positioned ^ ^2.4 ^0.9 run particle minecraft:smoke ~ ~ ~ 0.15 0.15 0.15 0.02 2 force
execute if score #bT bz.var matches ..0 run function nameless:boss/fire_go
