scoreboard players add @s bz.life 1
execute facing entity @a[limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
tag @s add bz.look_target
scoreboard players set #look bz.var 0
execute as @a[limit=1] at @s run function nameless:util/look35
tag @s remove bz.look_target
execute if score #look bz.var matches 1 run scoreboard players add @s bz.id 1
execute if score @s bz.id matches 5 run function nameless:fx/js/hollow
execute if score @s bz.id matches 5.. run function nameless:rig/remove
execute if score @s bz.life matches 200.. run function nameless:rig/remove
