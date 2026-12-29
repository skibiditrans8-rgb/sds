scoreboard players set @s bz.mode 0
scoreboard players set @s bz.hm 0
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #bT bz.var matches ..0 run scoreboard players set #bSt bz.var 0
