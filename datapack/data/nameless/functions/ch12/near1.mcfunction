scoreboard players operation #dx bz.var = #px bz.var
scoreboard players operation #dx bz.var -= #d1x bz.var
scoreboard players operation #dz bz.var = #pz bz.var
scoreboard players operation #dz bz.var -= #d1z bz.var
execute if score #built1 bz.var matches 0 if score #dx bz.var matches -48..48 if score #dz bz.var matches -48..48 run function nameless:ch12/make1
execute if score #dx bz.var matches -64..64 if score #dz bz.var matches -64..64 at @e[type=marker,tag=bz.site1,limit=1] run particle minecraft:witch ~ ~6 ~ 0.3 2.0 0.3 0.02 40 force
execute if score #dx bz.var matches -24..24 if score #dz bz.var matches -24..24 at @e[type=marker,tag=bz.site1,limit=1] run playsound minecraft:block.beacon.ambient block @a ~ ~1 ~ 1.5 0.6
