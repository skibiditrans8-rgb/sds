kill @e[type=marker,tag=bz.sorigin]
summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.sorigin"]}
tp @e[type=marker,tag=bz.sorigin] ~ ~ ~ ~ 0
scoreboard players operation #sWhich bz.var = #sNew bz.var
scoreboard players set #sK bz.var 0
scoreboard players set #sStage bz.var 0
scoreboard players set #sT bz.var 0
scoreboard players set #sTot bz.var 0
