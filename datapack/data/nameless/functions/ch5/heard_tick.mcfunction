scoreboard players add #heardT bz.var 1
execute if score #heard bz.var matches 1 if score #heardT bz.var matches 12 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.run hostile @s ^ ^ ^-14 2 0.9
execute if score #heard bz.var matches 1 if score #heardT bz.var matches 30 run function nameless:ch5/runner_spawn
execute if score #heard bz.var matches 1 if score #heardT bz.var matches 60.. unless entity @e[type=armor_stand,tag=bz.runner] run function nameless:ch5/runner_force
