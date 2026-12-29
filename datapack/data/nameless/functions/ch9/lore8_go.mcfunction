execute as @a at @s run playsound nameless:world.page player @s ~ ~ ~ 0.7 0.85
tellraw @a {"text":"✎ A reading lamp","color":"gold"}
tellraw @a {"text":"Still warm. Someone was sitting here a moment ago.","color":"gray","italic":true}
execute as @a at @s run playsound nameless:nameless.whisper hostile @s ^ ^ ^-2 0.9 0.8
