execute as @a[limit=1] at @s if predicate nameless:in_overworld unless entity @e[type=marker,tag=bz.trail,distance=..14] run summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.trail"]}
