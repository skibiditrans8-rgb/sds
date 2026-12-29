scoreboard players set @e[type=armor_stand,tag=bz.m1hunt] bz.m1h 0
scoreboard players set @e[type=armor_stand,tag=bz.m1hunt] bz.cd 0
scoreboard players set #hLook bz.var 0
kill @e[type=interaction,tag=bz.m1box]
summon minecraft:interaction ~ ~ ~ {Tags:["bz.ent","bz.m1box"],width:0.9f,height:2.0f,response:1b}
particle minecraft:block minecraft:magenta_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 30 force
particle minecraft:block minecraft:black_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 30 force
playsound nameless:glitch.burst hostile @a ~ ~ ~ 1 0.8
