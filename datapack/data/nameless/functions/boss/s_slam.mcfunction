scoreboard players set @s bz.mode 4
scoreboard players set @s bz.hm 3
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #bT bz.var matches 39 run function nameless:boss/ring1
execute if score #bT bz.var matches 37 run function nameless:boss/ring2
execute if score #bT bz.var matches 35 run function nameless:boss/ring3
execute if score #bT bz.var matches ..0 run scoreboard players set #bSt bz.var 0
