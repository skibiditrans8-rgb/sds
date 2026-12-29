execute unless score #bDp bz.var matches 1 run scoreboard players set @s bz.mode 10
execute unless score #bDp bz.var matches 1 run scoreboard players set @s bz.hm 8
execute if score #bDp bz.var matches 1 run scoreboard players set @s bz.mode 15
execute if score #bDp bz.var matches 1 run scoreboard players set @s bz.hm 13
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
