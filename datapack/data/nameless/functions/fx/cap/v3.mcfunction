execute if score #capT bz.var matches 1 run function nameless:fx/cap/spawn_side
execute if score #capT bz.var matches 10 run execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute if score #capT bz.var matches 14 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:nameless.moan hostile @a ~ ~ ~ 3.0 0.8
execute if score #capT bz.var matches 30 run function nameless:fx/cap/wind
execute if score #capT bz.var matches 75 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:nameless.growl hostile @a ~ ~ ~ 3.0 0.9
execute if score #capT bz.var = #capR bz.var run function nameless:fx/cap/v3_go
