execute if score #capT bz.var matches 1 run kill @e[type=armor_stand,tag=bz.capfig]
execute if score #capT bz.var matches 18 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_wood hostile @s ^6 ^1 ^3 1.6 1.0
execute if score #capT bz.var matches 60 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_stone hostile @s ^-5 ^1 ^-4 2.0 0.95
execute if score #capT bz.var matches 75 run function nameless:fx/cap/wind
execute if score #capT bz.var matches 110 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_wood hostile @s ^1.5 ^1.4 ^-1 2.4 0.85
execute if score #capT bz.var matches 114 run effect give @a minecraft:darkness 8 0 true
execute if score #capT bz.var matches 130 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:world.heartbeat hostile @s ^ ^ ^0 1.0 1.0
execute if score #capT bz.var matches 150 run function nameless:fx/cap/spawn_near
execute if score #capT bz.var matches 158 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 162 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:nameless.knock_wood hostile @a ~ ~ ~ 2.4 0.9
execute if score #capT bz.var matches 174 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:nameless.knock_wood hostile @a ~ ~ ~ 2.4 0.9
execute if score #capT bz.var matches 186 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:nameless.knock_wood hostile @a ~ ~ ~ 2.8 0.8
execute if score #capT bz.var matches 214 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:monster.scream_far hostile @a ~ ~ ~ 4.0 1.2
execute if score #capT bz.var matches 214 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.mode 3
execute if score #capT bz.var matches 214 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.hm 3
execute if score #capT bz.var matches 214 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.id 3
