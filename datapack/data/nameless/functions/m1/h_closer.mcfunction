scoreboard players set #look bz.var 0
tag @s add bz.look_target
execute as @a[limit=1,sort=nearest] at @s run function nameless:util/look35
tag @s remove bz.look_target
execute if score #look bz.var matches 1 run scoreboard players set @s bz.mode 0
execute if score #look bz.var matches 0 run scoreboard players add #cl bz.var 1
execute if score #cl bz.var matches 12.. at @s run function nameless:m1/h_step
execute at @s if entity @a[distance=..3.2] run function nameless:m1/h_charge
