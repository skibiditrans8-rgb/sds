scoreboard players set #los bz.var 0
scoreboard players set #ray bz.var 0
summon minecraft:marker ~ ~1.75 ~ {Tags:["bz.ent","bz.aim"]}
execute as @a[limit=1] at @s anchored eyes positioned ^ ^ ^ facing entity @e[type=marker,tag=bz.aim,limit=1] feet run function nameless:util/ray
kill @e[type=marker,tag=bz.aim]
execute if score #found bz.var matches 0 if score #los bz.var matches 0 unless entity @a[distance=..8] run function nameless:ch5/runner_make
execute if score #found bz.var matches 0 unless entity @a[distance=..34] run function nameless:ch5/runner_make
