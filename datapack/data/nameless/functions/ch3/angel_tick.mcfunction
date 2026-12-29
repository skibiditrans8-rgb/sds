tag @s add bz.look_target
scoreboard players set #seen bz.var 0
execute as @a[limit=1] at @s run function nameless:util/look65
scoreboard players set #los bz.var 0
execute if score #look bz.var matches 1 if entity @a[distance=..19] as @a[limit=1] at @s run function nameless:util/los
execute if score #los bz.var matches 1 run scoreboard players set #seen bz.var 1
tag @s remove bz.look_target
execute if score #seen bz.var matches 1 if score #obsSaid bz.var matches 0 if entity @a[distance=..16] run function nameless:ch3/first_seen
execute if score #seen bz.var matches 1 run scoreboard players set @s bz.cd 0
execute if score #seen bz.var matches 1 run scoreboard players set @s bz.mode 6
execute if score #seen bz.var matches 1 run scoreboard players set @s bz.hm 0
execute if score #seen bz.var matches 0 if score #grace bz.var matches ..0 run function nameless:ch3/angel_move
execute if score #grace bz.var matches ..0 if entity @a[distance=..1.5] run function nameless:ch3/caught
