execute if score #capT bz.var matches 1 run kill @e[type=armor_stand,tag=bz.capfig]
execute if score #capT bz.var matches 1 run execute as @a[limit=1] at @s run function nameless:fig/find_cap_dash
execute if score #capT bz.var matches 9 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 30 run function nameless:fx/cap/wind
execute if score #capT bz.var matches 125 run kill @e[type=armor_stand,tag=bz.capfig]
execute if score #capT bz.var matches 190 run execute as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/foot6
execute if score #capT bz.var matches 206 run execute as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/foot7
execute if score #capT bz.var matches 222 run execute as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/foot8
execute if score #capT bz.var matches 236 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 1.0 1.0
execute if score #capT bz.var matches 250 run function nameless:fx/cap/spawn_back
execute if score #capT bz.var matches 250 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.id 3
execute if score #capT bz.var matches 250 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:monster.scream_far hostile @a ~ ~ ~ 4.0 1.0
execute if score #capT bz.var matches 258 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
