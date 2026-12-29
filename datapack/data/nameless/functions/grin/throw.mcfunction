execute if score #gT bz.var matches 1 run scoreboard players set @s bz.mode 24
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.hm 4
execute if score #gT bz.var matches 1 run playsound minecraft:item.trident.riptide_2 hostile @a ~ ~ ~ 2 0.6
execute if score #gT bz.var matches ..14 run execute at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #gT bz.var matches 15 run function nameless:grin/volley
execute if score #gT bz.var matches 24 if score #gPh bz.var matches 3 run function nameless:grin/volley
execute if score #gT bz.var matches 32.. run function nameless:grin/to11
