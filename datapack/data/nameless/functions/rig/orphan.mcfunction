scoreboard players operation #rid bz.var = @s bz.rig
scoreboard players set #has bz.var 0
execute as @e[type=armor_stand,tag=bz.rb] if score @s bz.rig = #rid bz.var run scoreboard players set #has bz.var 1
execute if score #has bz.var matches 0 run kill @s
