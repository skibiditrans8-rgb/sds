function nameless:fx/cap/climb_check
scoreboard players set #smash bz.var 0
execute if score #climb bz.var matches 0 at @s unless entity @a[distance=..1.7] run function nameless:fx/cap/smash
execute if score #smash bz.var matches 1 if score @s bz.smcd matches 1 run scoreboard players set @s bz.mode 22
execute if score #smash bz.var matches 1 if score @s bz.smcd matches 5 run scoreboard players set @s bz.mode 23
execute if score #climb bz.var matches 0 if score #smash bz.var matches 0 at @s unless entity @a[distance=..1.7] run function nameless:rig/gstep_chase
execute if score #climb bz.var matches 0 if score #smash bz.var matches 0 at @s unless entity @a[distance=..1.7] run scoreboard players set @s bz.mode 2
execute if score #climb bz.var matches 0 at @s if entity @a[distance=..1.7] run scoreboard players set @s bz.mode 0
execute if score @s bz.cd matches 0 at @s if entity @a[distance=..2.8] run function nameless:m1/h_attack
execute if score @s bz.life matches 90 at @s if entity @a[distance=7..] run function nameless:m1/h_dash
execute if score @s bz.life matches 200 at @s if entity @a[distance=7..] run function nameless:m1/h_dash
execute if score @s bz.life matches 130.. unless entity @a[distance=..26] at @s run function nameless:m1/h_blink
