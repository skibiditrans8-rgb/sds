scoreboard players set #js bz.var 1
scoreboard players set #jsT bz.var 0
scoreboard players set #dk bz.var 160
effect give @s minecraft:slow_falling 15 0 true
effect give @s minecraft:resistance 3 4 true
effect clear @s minecraft:darkness
kill @e[type=marker,tag=bz.jslock]
summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.jslock"]}
tp @e[type=marker,tag=bz.jslock] ~ ~ ~ ~ ~
execute anchored eyes positioned ^ ^ ^ run function nameless:fx/js/init
