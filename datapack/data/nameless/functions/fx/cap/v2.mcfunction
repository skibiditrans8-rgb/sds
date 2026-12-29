execute if score #capT bz.var matches 1 run kill @e[type=armor_stand,tag=bz.capfig]
execute if score #capT bz.var matches 12 run execute as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/foot2
execute if score #capT bz.var matches 34 run execute as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/foot3
execute if score #capT bz.var matches 48 run function nameless:fx/cap/wind
execute if score #capT bz.var matches 56 run execute as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/foot4
execute if score #capT bz.var matches 78 run execute as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/foot5
execute if score #capT bz.var matches 92 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 0.9 1.0
execute if score #capT bz.var = #capR bz.var run function nameless:fx/cap/v2_spawn
execute if score #capS bz.var matches 1 run function nameless:fx/cap/v2_wait
execute if score #capS bz.var matches 2 run function nameless:fx/cap/v2_lunge
