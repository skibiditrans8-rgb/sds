scoreboard players set #gear1 bz.var 1
scoreboard players add #gears bz.var 1
scoreboard players set #cp bz.var 1
kill @e[tag=bz.gear1]
execute as @a at @s run playsound nameless:world.gear player @s ~ ~ ~ 1.0 1.0
execute if score #gears bz.var matches 1 run function nameless:ch5/scare1
execute if score #gears bz.var matches 2 run function nameless:ch5/scare2
execute if score #gears bz.var matches 3 run function nameless:ch5/scare3
