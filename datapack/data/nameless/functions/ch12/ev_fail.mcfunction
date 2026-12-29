scoreboard players set #ev bz.var 0
title @a actionbar {"text":"He heard you.","color":"red"}
execute as @a at @s run playsound minecraft:entity.warden.sonic_charge hostile @s ~ ~ ~ 1 1.4
nameless fx @a glitch 14
execute unless entity @e[type=armor_stand,tag=bz.m1hunt] as @a[limit=1] at @s run function nameless:fig/find_m1back
execute unless entity @e[type=armor_stand,tag=bz.m1hunt] as @a[limit=1] at @s run function nameless:fig/find_m1sur
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.m1hunt] at @s run function nameless:m1/h_charge
