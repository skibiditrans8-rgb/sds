tag @s add bz.look_target
scoreboard players set #look bz.var 0
scoreboard players set #los bz.var 0
execute as @a[limit=1] at @s run function nameless:util/look35
execute if score #look bz.var matches 1 as @a[limit=1] at @s run function nameless:util/los
tag @s remove bz.look_target
execute if score #look bz.var matches 1 if score #los bz.var matches 1 run scoreboard players add #peekSee bz.var 1
execute if score #peekSee bz.var >= #peekLim bz.var run scoreboard players set #peek bz.var 3
execute if entity @a[distance=..11] run scoreboard players set #peek bz.var 3
execute if score #peekT bz.var matches 300.. run scoreboard players set #peek bz.var 3
