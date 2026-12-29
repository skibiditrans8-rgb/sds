scoreboard players set @s bz.mode 3
scoreboard players set @s bz.hm 3
execute as @e[type=marker,tag=bz.lmark] at @s run function nameless:boss/leap_ring
execute if score #bT bz.var matches 1.. run function nameless:boss/leap_move
execute if score #bT bz.var matches ..0 run function nameless:boss/leap_land
