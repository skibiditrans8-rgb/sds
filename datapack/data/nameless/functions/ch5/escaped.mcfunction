scoreboard players set #step bz.state 5
scoreboard players set #t bz.state 0
kill @e[type=marker,tag=bz.crumb]
scoreboard players set #bang bz.var 1
scoreboard players set #bangT bz.var 0
scoreboard players set #amb bz.var 0
stopsound @a
execute as @a at @s run playsound nameless:scare.slam hostile @s ~ ~ ~ 1.0 1.0
execute in nameless:collapse run fill 31 64 78 31 66 80 minecraft:iron_bars
