execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 30 run tellraw @a ["",{"text":"<Josiah> ","color":"dark_gray"},{"text":"“…Good. Somebody has to remember the guilt too. Then nobody will ever be left alone in the dark again.”","color":"gold"}]
execute if score #t bz.state matches 170 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“May I…?”","color":"aqua"}]
execute if score #t bz.state matches 230 run execute in nameless:threshold run playsound nameless:nameless.knock_one player @a -2 65 10 2.5 1
execute if score #t bz.state matches 250 run execute in nameless:threshold run playsound nameless:nameless.knock_one player @a -2 65 10 2.5 1
execute if score #t bz.state matches 270 run execute in nameless:threshold run playsound nameless:nameless.knock_one player @a -2 65 10 2.5 1
execute if score #t bz.state matches 320 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“I’m back.”","color":"aqua"}]
execute if score #t bz.state matches 420 run tellraw @a ["",{"text":"<Josiah> ","color":"dark_gray"},{"text":"“I knew it was you.”","color":"gold"}]
execute if score #t bz.state matches 480 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.josiah] at @s run particle minecraft:end_rod ~ ~1.5 ~ 0.5 1 0.5 0.03 12 force
execute if score #t bz.state matches 480 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.edfig] at @s run particle minecraft:end_rod ~ ~1.5 ~ 0.5 1 0.5 0.03 12 force
execute if score #t bz.state matches 545 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.josiah] at @s run particle minecraft:end_rod ~ ~1.5 ~ 1 1.5 0.5 0.12 300 force
execute if score #t bz.state matches 545 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.josiah] run function nameless:rig/remove
execute if score #t bz.state matches 545 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.edfig] run function nameless:rig/remove
execute if score #t bz.state matches 545 run execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 1.2
execute if score #t bz.state matches 630 run function nameless:fx/fade
execute if score #t bz.state matches 630 run scoreboard players set #ending bz.var 1
execute if score #t bz.state matches 655.. run function nameless:ch10/finish
