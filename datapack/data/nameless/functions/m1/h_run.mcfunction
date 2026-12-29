function nameless:fx/cap/climb_check
execute if score #climb bz.var matches 0 at @s unless entity @a[distance=..1.7] run function nameless:rig/gstep_chase
execute if score #climb bz.var matches 0 at @s unless entity @a[distance=..1.7] run scoreboard players set @s bz.mode 2
execute if score #climb bz.var matches 0 at @s if entity @a[distance=..1.7] run scoreboard players set @s bz.mode 0
execute if score @s bz.cd matches 0 at @s if entity @a[distance=..2.8] run function nameless:m1/h_attack
execute if score @s bz.life matches 90 at @s if entity @a[distance=7..] run function nameless:m1/h_dash
execute if score @s bz.life matches 200 at @s if entity @a[distance=7..] run function nameless:m1/h_dash
execute if score @s bz.life matches 130.. unless entity @a[distance=..26] at @s run function nameless:m1/h_blink
