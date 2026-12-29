tp @s ~ 64 ~
execute at @e[type=marker,tag=bz.lmark,limit=1] run tp @s ~ 64 ~
kill @e[type=marker,tag=bz.lmark]
scoreboard players set #bSt bz.var 15
scoreboard players set #bT bz.var 28
scoreboard players set #bAtk bz.var 12
execute if score #bPh bz.var matches 1 run scoreboard players set #bLeap bz.var 380
execute if score #bPh bz.var matches 2 run scoreboard players set #bLeap bz.var 260
execute if score #bPh bz.var matches 3 run scoreboard players set #bLeap bz.var 180
execute at @s run function nameless:boss/leap_slam
