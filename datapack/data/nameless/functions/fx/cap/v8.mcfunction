execute if score #capT bz.var matches 1 run function nameless:fx/cap/spawn_far2
execute if score #capT bz.var matches 9 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 14 run function nameless:fx/cap/wind
execute if score #capT bz.var matches 40 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.id 1
execute if score #capT bz.var matches 41.. if score #capS bz.var matches 0 as @a[limit=1] at @s run function nameless:fx/cap/high
execute if score #capT bz.var matches 41.. if score #capS bz.var matches 0 if score #high bz.var matches 0 as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s if entity @a[distance=..8] run function nameless:fx/cap/v8_near
execute if score #capS bz.var matches 1 run function nameless:fx/cap/v8_stand
