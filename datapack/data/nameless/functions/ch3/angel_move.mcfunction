scoreboard players set @s bz.mode 1
scoreboard players set @s bz.hm 1
execute facing entity @a[limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #lamps bz.var matches ..2 run function nameless:rig/gstep_stalk
execute if score #lamps bz.var matches 3.. run function nameless:rig/gstep_fast
execute if score #moved bz.var matches 1 run scoreboard players set @s bz.cd 0
execute if score #moved bz.var matches 0 run scoreboard players add @s bz.cd 1
execute if score @s bz.cd matches 40.. run function nameless:ch3/spawn_angel
scoreboard players add #creakT bz.var 1
execute if score #creakT bz.var matches 14.. run playsound nameless:nameless.creak hostile @a ~ ~1.5 ~ 1.6 1
execute if score #creakT bz.var matches 14.. run scoreboard players set #creakT bz.var 0
