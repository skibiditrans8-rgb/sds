scoreboard players add #ray bz.var 1
execute if entity @e[type=marker,tag=bz.aim,distance=..0.9] run scoreboard players set #los bz.var 1
execute if score #los bz.var matches 0 if score #ray bz.var matches ..80 if block ~ ~ ~ #nameless:see_through positioned ^ ^ ^0.5 run function nameless:util/ray
