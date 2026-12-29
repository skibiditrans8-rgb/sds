scoreboard players add @s bz.life 1
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
scoreboard players set #look bz.var 0
scoreboard players set #los bz.var 0
tag @s add bz.look_target
execute as @a[limit=1,sort=nearest] at @s run function nameless:util/look20
execute if score #look bz.var matches 1 run function nameless:m1/los_far
tag @s remove bz.look_target
execute if score #los bz.var matches 1 run function nameless:m1/seen
execute unless score #los bz.var matches 1 if entity @s[tag=bz.seen] run scoreboard players add @s bz.m1 1
execute if score @s bz.life matches 1400.. unless entity @s[tag=bz.seen] run scoreboard players set @s bz.m1 99
execute if entity @a[distance=..16] run scoreboard players set @s bz.m1 99
execute if score @s bz.m1 matches 5.. run function nameless:rig/remove
