kill @e[type=marker,tag=bz.smk]
scoreboard players set #mod bz.var 4
function nameless:util/rng
scoreboard players operation #bTgt bz.var = #rng bz.var
scoreboard players add #bTgt bz.var 1
execute if score #bTgt bz.var matches 1 if score #brD1 bz.var matches 1 run scoreboard players set #bTgt bz.var 2
execute if score #bTgt bz.var matches 2 if score #brD2 bz.var matches 1 run scoreboard players set #bTgt bz.var 3
execute if score #bTgt bz.var matches 3 if score #brD3 bz.var matches 1 run scoreboard players set #bTgt bz.var 4
execute if score #bTgt bz.var matches 4 if score #brD4 bz.var matches 1 run scoreboard players set #bTgt bz.var 1
execute if score #bTgt bz.var matches 1 if score #brD1 bz.var matches 1 run scoreboard players set #bTgt bz.var 2
execute if score #bTgt bz.var matches 2 if score #brD2 bz.var matches 1 run scoreboard players set #bTgt bz.var 3
execute if score #bTgt bz.var matches 3 if score #brD3 bz.var matches 1 run scoreboard players set #bTgt bz.var 4
execute if score #bTgt bz.var matches 4 if score #brD4 bz.var matches 1 run scoreboard players set #bTgt bz.var 1
execute if score #bTgt bz.var matches 1 run summon minecraft:marker -8.5 64 -2.5 {Tags:["bz.ent","bz.smk","bz.lv_threshold"]}
execute if score #bTgt bz.var matches 2 run summon minecraft:marker -4.5 64 -7.5 {Tags:["bz.ent","bz.smk","bz.lv_threshold"]}
execute if score #bTgt bz.var matches 3 run summon minecraft:marker 5.5 64 -7.5 {Tags:["bz.ent","bz.smk","bz.lv_threshold"]}
execute if score #bTgt bz.var matches 4 run summon minecraft:marker 9.5 64 -2.5 {Tags:["bz.ent","bz.smk","bz.lv_threshold"]}
scoreboard players add #bSm bz.var 1
scoreboard players set #bSt bz.var 9
scoreboard players set #bSw bz.var 0
scoreboard players set #bT bz.var 170
scoreboard players set @s bz.mode 2
scoreboard players set @s bz.hm 5
playsound nameless:boss.roar hostile @a ~ ~ ~ 2.5 0.9
title @a actionbar {"text":"He is going for a brazier!","color":"red"}
