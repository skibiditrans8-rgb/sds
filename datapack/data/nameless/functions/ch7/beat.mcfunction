scoreboard players set #hb bz.var 0
execute if score #loop bz.var matches 5 run execute as @a at @s run playsound nameless:world.heartbeat hostile @s ~ ~ ~ 0.8 1.0
execute if score #loop bz.var matches ..4 run execute as @a at @s run playsound nameless:world.tick ambient @s ~ ~ ~ 0.5 1.0
