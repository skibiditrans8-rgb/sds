execute if score #capT bz.var matches 1 run function nameless:fx/cap/spawn_h1
execute if score #capT bz.var matches 9 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 30 run function nameless:fx/cap/wind
execute if score #capT bz.var matches 70 run function nameless:fx/blink
execute if score #capT bz.var matches 70 run function nameless:fx/cap/spawn_h2
execute if score #capT bz.var matches 70 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 0.8 1.0
execute if score #capT bz.var matches 135 run function nameless:fx/blink
execute if score #capT bz.var matches 135 run function nameless:fx/cap/spawn_h3
execute if score #capT bz.var matches 135 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 0.9 1.0
execute if score #capT bz.var matches 195 run function nameless:fx/blink
execute if score #capT bz.var matches 195 run function nameless:fx/cap/spawn_h4
execute if score #capT bz.var matches 195 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 1.0 1.0
execute if score #capT bz.var matches 195 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:nameless.whisper hostile @a ~ ~ ~ 1.5 0.8
execute if score #capT bz.var matches 250 run function nameless:fx/blink
execute if score #capT bz.var matches 250 run function nameless:fx/cap/spawn_h5
execute if score #capT bz.var matches 250 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:monster.scream_far hostile @a ~ ~ ~ 4.0 1.2
execute if score #capT bz.var matches 250 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.id 3
execute if score #capT bz.var matches 80 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 145 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 205 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 258 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
