effect give @a minecraft:darkness 9 0 true
execute as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 1 0.8
execute as @a at @s run playsound minecraft:ambient.cave hostile @s ~ ~ ~ 1 0.6
execute as @a[limit=1] at @s run function nameless:fig/find_m1dark
