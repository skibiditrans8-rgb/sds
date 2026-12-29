tellraw @a {"text":"Winch parts: 1/3 (checkpoint)","color":"gold"}
effect give @a minecraft:darkness 7 0 true
execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_stone hostile @s ^ ^1 ^-4 2 1
