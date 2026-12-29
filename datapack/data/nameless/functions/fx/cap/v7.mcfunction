execute if score #capT bz.var matches 1 run kill @e[type=armor_stand,tag=bz.capfig]
execute if score #capT bz.var matches 1 run effect give @a minecraft:darkness 30 0 true
execute if score #capT bz.var matches 20 run function nameless:fx/cap/wind
execute if score #capT bz.var matches 40 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 0.9 1.0
execute if score #capT bz.var matches 90 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.whisper hostile @s ^3 ^1.6 ^-1 1.0 0.85
execute if score #capT bz.var matches 130 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.whisper hostile @s ^-3 ^1.6 ^-1.5 1.1 0.8
execute if score #capT bz.var matches 165 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.breath hostile @s ^ ^1.6 ^-0.8 1.3 0.8
execute if score #capT bz.var matches 195 run function nameless:fx/cap/v7_go
