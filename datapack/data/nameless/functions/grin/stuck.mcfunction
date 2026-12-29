execute if score #gT bz.var matches 1 run scoreboard players set @s bz.mode 10
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.hm 8
execute if score #gT bz.var matches 1 run title @a actionbar {"text":"It's stuck! Strike now!","color":"yellow"}
execute if score #gT bz.var matches 1 run playsound minecraft:entity.warden.hurt hostile @a ~ ~ ~ 2 0.7
execute if score #gT bz.var matches 4 at @s run particle minecraft:crit ~ ~2.2 ~ 0.8 1 0.8 0.1 14 force
execute if score #gT bz.var matches 12 at @s run particle minecraft:crit ~ ~2.2 ~ 0.8 1 0.8 0.1 14 force
execute if score #gT bz.var matches 20 at @s run particle minecraft:crit ~ ~2.2 ~ 0.8 1 0.8 0.1 14 force
execute if score #gT bz.var matches 28 at @s run particle minecraft:crit ~ ~2.2 ~ 0.8 1 0.8 0.1 14 force
execute if score #gT bz.var matches 36 at @s run particle minecraft:crit ~ ~2.2 ~ 0.8 1 0.8 0.1 14 force
execute if score #gT bz.var matches 44 at @s run particle minecraft:crit ~ ~2.2 ~ 0.8 1 0.8 0.1 14 force
execute if score #gT bz.var matches 52 at @s run particle minecraft:crit ~ ~2.2 ~ 0.8 1 0.8 0.1 14 force
execute if score #gT bz.var matches 56.. run function nameless:grin/to11
