scoreboard players set @s bz.mode 12
scoreboard players set @s bz.hm 3
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #bT bz.var matches ..0 run function nameless:boss/rise_done
