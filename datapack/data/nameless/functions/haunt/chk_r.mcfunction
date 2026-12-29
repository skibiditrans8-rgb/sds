scoreboard players set #los bz.var 0
scoreboard players set #ray bz.var 0
summon minecraft:marker ^-0.7 ^1.75 ^-0.85 {Tags:["bz.ent","bz.aim"]}
execute as @a[limit=1] at @s anchored eyes positioned ^ ^ ^ facing entity @e[type=marker,tag=bz.aim,limit=1] feet run function nameless:util/ray
kill @e[type=marker,tag=bz.aim]
execute if score #los bz.var matches 1 run function nameless:haunt/spawn_r
