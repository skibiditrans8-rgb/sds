execute as @a[limit=1] at @s as @e[type=marker,tag=bz.rt,sort=nearest,limit=1] run scoreboard players operation #pi bz.var = @s bz.id
execute if score #bang bz.var matches 3 run scoreboard players set #pi bz.var 0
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
scoreboard players operation #anim bz.var = @s bz.life
scoreboard players operation #anim bz.var %= #c40 bz.var
execute if score #anim bz.var matches 1 if score @s bz.life matches 80.. at @s run playsound nameless:monster.scream_far hostile @a ~ ~1 ~ 2 1.1
execute if score #bang bz.var matches 1 if entity @s[x=29.9,y=63,z=77,dx=4,dy=4,dz=5] run function nameless:ch5/bang_start
execute if score #bang bz.var matches 3 if entity @s[x=0,y=60,z=70,dx=14.9,dy=10,dz=12] run function nameless:ch5/bang_gone
execute unless score #bang bz.var matches 1.. at @s if entity @a[distance=..1.5] run function nameless:ch5/chase_caught
