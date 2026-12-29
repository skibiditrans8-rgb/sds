tag @s add bz.look_target
scoreboard players set #look bz.var 0
execute as @a[limit=1] at @s run function nameless:util/look35
tag @s remove bz.look_target
