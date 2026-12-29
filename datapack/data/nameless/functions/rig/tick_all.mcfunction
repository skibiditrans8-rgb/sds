execute as @e[type=armor_stand,tag=bz.rb] at @s run function nameless:fig/tick
execute as @e[type=armor_stand,tag=bz.rb] at @s run function nameless:rig/update
scoreboard players add #orphT bz.var 1
execute if score #orphT bz.var matches 10.. run function nameless:rig/orphans
