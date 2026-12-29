scoreboard players set #bo bz.var 2
scoreboard players set #boT bz.var 360
effect give @a minecraft:darkness 8 0 true
execute as @a at @s run playsound nameless:nameless.moan hostile @s ~ ~ ~ 1.0 0.8
execute as @a at @s run playsound nameless:world.heartbeat hostile @s ~ ~ ~ 0.9 1.0
scoreboard players set #found bz.var 0
execute as @a[limit=1] at @s run function nameless:fig/find_arun
execute if score #found bz.var matches 0 run function nameless:ch9/bo_nospawn
