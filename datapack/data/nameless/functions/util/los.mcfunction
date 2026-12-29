scoreboard players set #los bz.var 0
scoreboard players set #ray bz.var 0
execute at @e[tag=bz.look_target,limit=1] run summon minecraft:marker ~ ~1.9 ~ {Tags:["bz.ent","bz.aim"]}
execute anchored eyes positioned ^ ^ ^ facing entity @e[type=marker,tag=bz.aim,limit=1] feet run function nameless:util/ray
kill @e[type=marker,tag=bz.aim]
