execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 2 run function nameless:ch10/lamp_on
execute if score #t bz.state matches 2 run execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 0.9
execute if score #t bz.state matches 2 run effect give @a minecraft:darkness 3 0 true
execute if score #t bz.state matches 8 run function nameless:boss/skin_j
execute if score #t bz.state matches 8 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 0.60
execute if score #t bz.state matches 8 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 8 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 12 run function nameless:boss/skin_b
execute if score #t bz.state matches 12 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 0.68
execute if score #t bz.state matches 12 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 12 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 15 run function nameless:boss/skin_j
execute if score #t bz.state matches 15 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 0.76
execute if score #t bz.state matches 15 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 15 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 18 run function nameless:boss/skin_b
execute if score #t bz.state matches 18 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 0.84
execute if score #t bz.state matches 18 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 18 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 20 run function nameless:boss/skin_j
execute if score #t bz.state matches 20 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 0.92
execute if score #t bz.state matches 20 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 20 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 22 run function nameless:boss/skin_b
execute if score #t bz.state matches 22 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 1.00
execute if score #t bz.state matches 22 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 22 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 24 run function nameless:boss/skin_j
execute if score #t bz.state matches 24 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 1.08
execute if score #t bz.state matches 24 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 24 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 26 run function nameless:boss/skin_b
execute if score #t bz.state matches 26 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 1.16
execute if score #t bz.state matches 26 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 26 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 27 run function nameless:boss/skin_j
execute if score #t bz.state matches 27 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 1.24
execute if score #t bz.state matches 27 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 27 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 28 run function nameless:boss/skin_b
execute if score #t bz.state matches 28 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 1.32
execute if score #t bz.state matches 28 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 28 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 29 run function nameless:boss/skin_j
execute if score #t bz.state matches 29 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 1.40
execute if score #t bz.state matches 29 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 29 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 30 run function nameless:boss/skin_b
execute if score #t bz.state matches 30 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 1.48
execute if score #t bz.state matches 30 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 30 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 31 run function nameless:boss/skin_j
execute if score #t bz.state matches 31 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound minecraft:block.amethyst_block.resonate hostile @a ~ ~ ~ 2 1.56
execute if score #t bz.state matches 31 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.6 ~ 0.4 0.8 0.4 0.08 14 force
execute if score #t bz.state matches 31 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:soul ~ ~1 ~ 0.3 0.6 0.3 0.04 6 force
execute if score #t bz.state matches 8 run execute as @a at @s run tp @s ~ ~ ~ ~0.50 ~0.30
execute if score #t bz.state matches 9 run execute as @a at @s run tp @s ~ ~ ~ ~-0.55 ~-0.25
execute if score #t bz.state matches 10 run execute as @a at @s run tp @s ~ ~ ~ ~0.40 ~-0.35
execute if score #t bz.state matches 11 run execute as @a at @s run tp @s ~ ~ ~ ~-0.45 ~0.30
execute if score #t bz.state matches 12 run execute as @a at @s run tp @s ~ ~ ~ ~0.50 ~0.30
execute if score #t bz.state matches 13 run execute as @a at @s run tp @s ~ ~ ~ ~-0.55 ~-0.25
execute if score #t bz.state matches 14 run execute as @a at @s run tp @s ~ ~ ~ ~0.40 ~-0.35
execute if score #t bz.state matches 15 run execute as @a at @s run tp @s ~ ~ ~ ~-0.45 ~0.30
execute if score #t bz.state matches 16 run execute as @a at @s run tp @s ~ ~ ~ ~0.50 ~0.30
execute if score #t bz.state matches 17 run execute as @a at @s run tp @s ~ ~ ~ ~-0.55 ~-0.25
execute if score #t bz.state matches 18 run execute as @a at @s run tp @s ~ ~ ~ ~0.40 ~-0.35
execute if score #t bz.state matches 19 run execute as @a at @s run tp @s ~ ~ ~ ~-0.45 ~0.30
execute if score #t bz.state matches 20 run execute as @a at @s run tp @s ~ ~ ~ ~0.50 ~0.30
execute if score #t bz.state matches 21 run execute as @a at @s run tp @s ~ ~ ~ ~-0.55 ~-0.25
execute if score #t bz.state matches 22 run execute as @a at @s run tp @s ~ ~ ~ ~0.40 ~-0.35
execute if score #t bz.state matches 23 run execute as @a at @s run tp @s ~ ~ ~ ~-0.45 ~0.30
execute if score #t bz.state matches 24 run execute as @a at @s run tp @s ~ ~ ~ ~0.50 ~0.30
execute if score #t bz.state matches 25 run execute as @a at @s run tp @s ~ ~ ~ ~-0.55 ~-0.25
execute if score #t bz.state matches 26 run execute as @a at @s run tp @s ~ ~ ~ ~0.40 ~-0.35
execute if score #t bz.state matches 27 run execute as @a at @s run tp @s ~ ~ ~ ~-0.45 ~0.30
execute if score #t bz.state matches 28 run execute as @a at @s run tp @s ~ ~ ~ ~0.50 ~0.30
execute if score #t bz.state matches 29 run execute as @a at @s run tp @s ~ ~ ~ ~-0.55 ~-0.25
execute if score #t bz.state matches 30 run execute as @a at @s run tp @s ~ ~ ~ ~0.40 ~-0.35
execute if score #t bz.state matches 31 run execute as @a at @s run tp @s ~ ~ ~ ~-0.45 ~0.30
execute if score #t bz.state matches 32 run execute as @a at @s run tp @s ~ ~ ~ ~0.50 ~0.30
execute if score #t bz.state matches 33 run execute as @a at @s run tp @s ~ ~ ~ ~-0.55 ~-0.25
execute if score #t bz.state matches 34 run execute as @a at @s run tp @s ~ ~ ~ ~0.40 ~-0.35
execute if score #t bz.state matches 6 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 6 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 9 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 9 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 12 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 12 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 15 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 15 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 18 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 18 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 21 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 21 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 24 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 24 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 27 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 27 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 30 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 30 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 33 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~0.1 ~ 0.7 0.1 0.7 0.1 10 force
execute if score #t bz.state matches 33 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:dust 1.0 0.85 0.4 1.6 ~ ~2.4 ~ 0.5 1.0 0.5 0 14 force
execute if score #t bz.state matches 36 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run function nameless:ch10/josiah_make
execute if score #t bz.state matches 36 run function nameless:boss/kill
execute if score #t bz.state matches 36 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.josiah] at @s run particle minecraft:end_rod ~ ~1.5 ~ 0.5 1 0.5 0.06 160 force
execute if score #t bz.state matches 36 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.josiah] at @s run particle minecraft:flash ~ ~1.5 ~ 0 0 0 0 1 force
execute if score #t bz.state matches 36 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.josiah] at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.9 0.4 0.3 50 force
execute if score #t bz.state matches 36 run execute as @a at @s run playsound minecraft:block.beacon.activate player @s ~ ~ ~ 1.2 1.3
execute if score #t bz.state matches 36 run execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 1.1
execute if score #t bz.state matches 36 run function nameless:ch10/lamp_on
execute if score #t bz.state matches 60 run execute as @a at @s run playsound nameless:music.ending_good record @s ~ ~ ~ 0.55 1.0
execute if score #t bz.state matches 90 run tellraw @a ["",{"text":"<Josiah> ","color":"dark_gray"},{"text":"“…Josiah. My name is Josiah.”","color":"gold"}]
execute if score #t bz.state matches 220 run tellraw @a ["",{"text":"<Josiah> ","color":"dark_gray"},{"text":"“I held the beam. I waited for three knocks.”","color":"gold"}]
execute if score #t bz.state matches 330 run function nameless:ch10/edmund_make
execute if score #t bz.state matches 330 run execute in nameless:threshold run particle minecraft:soul -2.5 65.5 4.5 0.3 0.8 0.3 0.02 60 force
execute if score #t bz.state matches 370 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“Josiah… I was afraid. I ran — and then I made sure that nobody remembered you. Not even me.”","color":"aqua"}]
execute if score #t bz.state matches 530 run tellraw @a ["",{"text":"<Josiah> ","color":"dark_gray"},{"text":"“All this time I did not even know whom I was waiting for.”","color":"gold"}]
execute if score #t bz.state matches 660 run tellraw @a ["",{"text":"<Josiah> ","color":"dark_gray"},{"text":"“You remember me. And him? Should I remember him too?”","color":"gold"}]
execute if score #t bz.state matches 720.. run function nameless:ch10/ask_forgive
execute if score #t bz.state matches 720.. run scoreboard players set #step bz.state 9
execute if score #t bz.state matches 720.. run scoreboard players set #t bz.state 0
