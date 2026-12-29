function nameless:fx/cap/spawn_behind
scoreboard players set #capS bz.var 1
scoreboard players set #capW bz.var 0
scoreboard players set #capSee bz.var 0
execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.breath hostile @s ^ ^1.6 ^-1.2 1.2 0.85
