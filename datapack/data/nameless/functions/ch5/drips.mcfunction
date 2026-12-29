scoreboard players add #dripT bz.var 1
execute if score #dripT bz.var matches 9.. at @e[type=marker,tag=bz.drip] run particle minecraft:dripping_water ~ ~ ~ 0.4 0 0.4 0 1
execute if score #dripT bz.var matches 9.. run scoreboard players set #dripT bz.var 0
