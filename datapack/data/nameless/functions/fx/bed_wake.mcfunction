scoreboard players set #bedDone bz.var 1
scoreboard players set #bedT bz.var 0
execute as @a[limit=1] at @s run playsound nameless:nameless.knock_wood hostile @s ~ ~ ~ 1.5 0.8
execute as @a[limit=1] at @s run tp @s ~ ~ ~
