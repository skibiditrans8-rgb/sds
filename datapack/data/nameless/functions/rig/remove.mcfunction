scoreboard players operation #rid bz.var = @s bz.rig
execute as @e[type=armor_stand,tag=bz.rh] if score @s bz.rig = #rid bz.var run kill @s
kill @s
