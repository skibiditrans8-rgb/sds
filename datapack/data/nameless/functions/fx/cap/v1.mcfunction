execute if score #capT bz.var matches 1 run function nameless:fx/cap/spawn_far
execute if score #capT bz.var matches 10 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 25 run function nameless:fx/cap/wind
execute if score #capT bz.var matches 70 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 0.8 1.0
execute if score #capT bz.var matches 110 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:nameless.breath hostile @a ~ ~ ~ 2.0 0.8
execute if score #capT bz.var = #capR bz.var run function nameless:fx/cap/v1_go
