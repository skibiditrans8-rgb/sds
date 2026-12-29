execute store result score #gm bz.var run data get entity @a[limit=1] playerGameType
execute store result score #ki bz.var run gamerule keepInventory
kill @e[type=marker,tag=bz.return]
execute at @a[limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.return"]}
execute as @a[limit=1] at @s run tp @e[type=marker,tag=bz.return,limit=1] ~ ~ ~ ~ ~
execute at @e[type=marker,tag=bz.return,limit=1] run forceload add ~ ~
