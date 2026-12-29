scoreboard players set #br1 bz.var 0
scoreboard players set #br2 bz.var 0
scoreboard players set #br3 bz.var 0
scoreboard players set #br4 bz.var 0
execute if score #brD1 bz.var matches 0 in nameless:threshold run setblock -9 64 -3 minecraft:soul_campfire[lit=false]
execute if score #brD2 bz.var matches 0 in nameless:threshold run setblock -5 64 -8 minecraft:soul_campfire[lit=false]
execute if score #brD3 bz.var matches 0 in nameless:threshold run setblock 5 64 -8 minecraft:soul_campfire[lit=false]
execute if score #brD4 bz.var matches 0 in nameless:threshold run setblock 9 64 -3 minecraft:soul_campfire[lit=false]
