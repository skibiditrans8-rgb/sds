scoreboard players set #ev bz.var 0
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.m1hunt] at @s run function nameless:m1/vanish
execute as @a at @s run playsound minecraft:block.bell.resonate hostile @s ~ ~ ~ 0.8 0.5
title @a actionbar {"text":"He lost you. For now.","color":"gray"}
scoreboard players set #huntT bz.var 0
