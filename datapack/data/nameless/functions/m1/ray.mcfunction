scoreboard players add #ray bz.var 1
execute if entity @e[type=marker,tag=bz.aim,distance=..1.2] run scoreboard players set #los bz.var 1
execute if score #los bz.var matches 0 if score #ray bz.var matches ..90 if block ~ ~ ~ #nameless:see_through positioned ^ ^ ^1 run function nameless:m1/ray
