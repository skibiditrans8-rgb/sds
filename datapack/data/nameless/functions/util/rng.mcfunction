execute at @a[limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.rng"]}
execute store result score #rng bz.var run data get entity @e[type=marker,tag=bz.rng,limit=1] UUID[0]
kill @e[type=marker,tag=bz.rng]
scoreboard players operation #rng bz.var %= #mod bz.var
