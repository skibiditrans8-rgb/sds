execute as @a[limit=1] at @s as @e[type=marker,tag=bz.rt,sort=nearest,limit=1] run scoreboard players operation #pi bz.var = @s bz.id
scoreboard players set #pi bz.var 0
execute as @e[type=marker,tag=bz.rt,sort=nearest,limit=1] run scoreboard players operation #ci bz.var = @s bz.id
scoreboard players operation #cd bz.var = #pi bz.var
scoreboard players operation #cd bz.var -= #ci bz.var
scoreboard players operation #ctg bz.var = #ci bz.var
execute if score #cd bz.var matches 1.. run scoreboard players add #ctg bz.var 1
execute if score #cd bz.var matches ..-1 run scoreboard players remove #ctg bz.var 1
execute as @e[type=marker,tag=bz.rt] if score @s bz.id = #ctg bz.var run tag @s add bz.rtT
execute unless score #cd bz.var matches 0 if entity @e[type=marker,tag=bz.rtT] facing entity @e[type=marker,tag=bz.rtT,limit=1] feet rotated ~ 0 run function nameless:ch5/chaser_go
execute if score #cd bz.var matches 0 facing entity @a[limit=1] feet rotated ~ 0 run function nameless:ch5/chaser_go
tag @e[type=marker,tag=bz.rtT] remove bz.rtT
