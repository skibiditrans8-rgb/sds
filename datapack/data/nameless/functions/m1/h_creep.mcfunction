scoreboard players set #look bz.var 0
tag @s add bz.look_target
execute as @a[limit=1,sort=nearest] at @s run function nameless:util/look65
tag @s remove bz.look_target
execute if score #look bz.var matches 0 run scoreboard players set @s bz.mode 1
scoreboard players set #smash bz.var 0
execute if score #look bz.var matches 0 at @s run function nameless:fx/cap/smash
execute if score #smash bz.var matches 1 if score @s bz.smcd matches 1 run scoreboard players set @s bz.mode 22
execute if score #smash bz.var matches 1 if score @s bz.smcd matches 5 run scoreboard players set @s bz.mode 23
execute if score #look bz.var matches 0 if score #smash bz.var matches 0 if block ^ ^0.5 ^0.6 #nameless:passable run tp @s ^ ^ ^0.1
execute if score #look bz.var matches 1 run scoreboard players set @s bz.mode 0
execute if score #look bz.var matches 1 run scoreboard players add #hLook bz.var 1
execute if score @s bz.life matches 10 run playsound nameless:nameless.breath hostile @a ~ ~1.6 ~ 1.4 0.8
execute if score @s bz.life matches 80 run playsound nameless:nameless.breath hostile @a ~ ~1.6 ~ 1.4 0.7
execute if score #hLook bz.var matches 30.. run function nameless:m1/h_charge
execute if entity @a[distance=..3] run function nameless:m1/h_charge
