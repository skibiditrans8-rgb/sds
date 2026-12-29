scoreboard players set #look bz.var 0
tag @s add bz.look_target
execute as @a[limit=1,sort=nearest] at @s run function nameless:util/look35
tag @s remove bz.look_target
execute if score #look bz.var matches 1 run scoreboard players add #hLook bz.var 1
execute if score #hLook bz.var matches 14.. run function nameless:m1/h_charge
execute if score @s bz.life matches 55.. run function nameless:m1/h_charge
