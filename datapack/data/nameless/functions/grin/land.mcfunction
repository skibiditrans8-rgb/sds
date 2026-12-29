execute at @s run tp @s ~ 64 ~
scoreboard players set #lh bz.var 0
execute at @s run function nameless:grin/shockwave
execute if score #lh bz.var matches 1 run function nameless:grin/to11
execute if score #lh bz.var matches 0 run function nameless:grin/to5
kill @e[type=marker,tag=bz.lmk]
