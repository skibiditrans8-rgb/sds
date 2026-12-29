scoreboard players add #capW bz.var 1
execute if score #capW bz.var matches 14 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.whisper hostile @s ^ ^1.6 ^-0.9 1.2 0.8
execute if score #capW bz.var matches 30 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 1.0 1.0
execute if score #capW bz.var matches 46.. run function nameless:fx/cap/v8_snap
