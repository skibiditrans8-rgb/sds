scoreboard players set @s bz.mode 10
scoreboard players set @s bz.hm 8
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
particle minecraft:soul_fire_flame ~ ~0.3 ~ 0.5 0.2 0.5 0.01 3 force
execute if score #bSt bz.var matches 5 if score #bHP bz.var <= #bGoal bz.var run function nameless:boss/stun_end
execute if score #bSt bz.var matches 5 if score #bT bz.var matches ..0 run function nameless:boss/stun_end
