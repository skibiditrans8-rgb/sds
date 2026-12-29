execute if score #mel bz.var matches 1 run stopsound @a record
execute if score #mel bz.var matches 1 run playsound nameless:music.box_full record @a 0.5 66 -1.5 3 1
execute if score #mel bz.var matches 9 at @e[type=marker,tag=bz.chime4] run particle minecraft:dust 0.15 0.95 0.25 3.0 ~ ~0.2 ~ 0.25 0.35 0.25 0 45 force
execute if score #mel bz.var matches 9 at @e[type=marker,tag=bz.chime4] run particle minecraft:note ~ ~0.9 ~ 0 0 0 1 1 force
execute if score #mel bz.var matches 22 at @e[type=marker,tag=bz.chime2] run particle minecraft:dust 1.0 0.85 0.05 3.0 ~ ~0.2 ~ 0.25 0.35 0.25 0 45 force
execute if score #mel bz.var matches 22 at @e[type=marker,tag=bz.chime2] run particle minecraft:note ~ ~0.9 ~ 0 0 0 1 1 force
execute if score #mel bz.var matches 35 at @e[type=marker,tag=bz.chime3] run particle minecraft:dust 0.15 0.35 1.0 3.0 ~ ~0.2 ~ 0.25 0.35 0.25 0 45 force
execute if score #mel bz.var matches 35 at @e[type=marker,tag=bz.chime3] run particle minecraft:note ~ ~0.9 ~ 0 0 0 1 1 force
execute if score #mel bz.var matches 48 at @e[type=marker,tag=bz.chime1] run particle minecraft:dust 1.0 0.15 0.1 3.0 ~ ~0.2 ~ 0.25 0.35 0.25 0 45 force
execute if score #mel bz.var matches 48 at @e[type=marker,tag=bz.chime1] run particle minecraft:note ~ ~0.9 ~ 0 0 0 1 1 force
execute if score #mel bz.var matches 74 at @e[type=marker,tag=bz.chime2] run particle minecraft:dust 1.0 0.85 0.05 3.0 ~ ~0.2 ~ 0.25 0.35 0.25 0 45 force
execute if score #mel bz.var matches 74 at @e[type=marker,tag=bz.chime2] run particle minecraft:note ~ ~0.9 ~ 0 0 0 1 1 force
execute if score #mel bz.var matches 87 at @e[type=marker,tag=bz.chime1] run particle minecraft:dust 1.0 0.15 0.1 3.0 ~ ~0.2 ~ 0.25 0.35 0.25 0 45 force
execute if score #mel bz.var matches 87 at @e[type=marker,tag=bz.chime1] run particle minecraft:note ~ ~0.9 ~ 0 0 0 1 1 force
execute if score #mel bz.var matches 100 run stopsound @a record nameless:music.box_full
scoreboard players add #mel bz.var 1
execute if score #mel bz.var matches 101.. run scoreboard players set #mel bz.var 0
