scoreboard players set #ray bz.var 0
execute at @s run summon minecraft:marker ~ ~1.5 ~ {Tags:["bz.ent","bz.aim"]}
execute as @a[limit=1,sort=nearest] at @s anchored eyes positioned ^ ^ ^ facing entity @e[type=marker,tag=bz.aim,limit=1] feet run function nameless:m1/ray
kill @e[type=marker,tag=bz.aim]
