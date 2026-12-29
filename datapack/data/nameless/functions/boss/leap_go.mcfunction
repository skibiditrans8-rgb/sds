scoreboard players set #bSt bz.var 14
scoreboard players set #bT bz.var 18
kill @e[type=marker,tag=bz.lmark]
execute at @a[limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.lmark"]}
scoreboard players set #bSpd bz.var 90
execute if entity @e[type=marker,tag=bz.lmark,distance=..15] run scoreboard players set #bSpd bz.var 79
execute if entity @e[type=marker,tag=bz.lmark,distance=..13] run scoreboard players set #bSpd bz.var 68
execute if entity @e[type=marker,tag=bz.lmark,distance=..11] run scoreboard players set #bSpd bz.var 57
execute if entity @e[type=marker,tag=bz.lmark,distance=..9] run scoreboard players set #bSpd bz.var 46
execute if entity @e[type=marker,tag=bz.lmark,distance=..7] run scoreboard players set #bSpd bz.var 36
execute if entity @e[type=marker,tag=bz.lmark,distance=..5] run scoreboard players set #bSpd bz.var 28
playsound nameless:boss.roar hostile @a ~ ~ ~ 2.5 1.3
particle minecraft:cloud ~ ~0.2 ~ 0.6 0.1 0.6 0.05 20 force
