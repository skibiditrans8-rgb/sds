tag @e[type=marker,tag=bz.crumbLast] remove bz.crumbLast
summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.crumb","bz.crumbLast"]}
scoreboard players add #crumbN bz.var 1
scoreboard players operation @e[type=marker,tag=bz.crumbLast] bz.id = #crumbN bz.var
scoreboard players operation #cmin bz.var = #crumbN bz.var
scoreboard players remove #cmin bz.var 100
execute as @e[type=marker,tag=bz.crumb] if score @s bz.id <= #cmin bz.var run kill @s
