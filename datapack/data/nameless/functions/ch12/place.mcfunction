execute store result score #px bz.var run data get entity @s Pos[0]
execute store result score #pz bz.var run data get entity @s Pos[2]
scoreboard players set #mod bz.var 12
function nameless:util/rng
scoreboard players operation #k bz.var = #rng bz.var
scoreboard players operation #d1x bz.var = #px bz.var
scoreboard players set #mod bz.var 81
function nameless:util/rng
scoreboard players operation #d1x bz.var += #rng bz.var
scoreboard players remove #d1x bz.var 40
scoreboard players operation #d1z bz.var = #pz bz.var
scoreboard players set #mod bz.var 81
function nameless:util/rng
scoreboard players operation #d1z bz.var += #rng bz.var
scoreboard players remove #d1z bz.var 40
scoreboard players operation #d2x bz.var = #px bz.var
scoreboard players set #mod bz.var 81
function nameless:util/rng
scoreboard players operation #d2x bz.var += #rng bz.var
scoreboard players remove #d2x bz.var 40
scoreboard players operation #d2z bz.var = #pz bz.var
scoreboard players set #mod bz.var 81
function nameless:util/rng
scoreboard players operation #d2z bz.var += #rng bz.var
scoreboard players remove #d2z bz.var 40
scoreboard players operation #d3x bz.var = #px bz.var
scoreboard players set #mod bz.var 81
function nameless:util/rng
scoreboard players operation #d3x bz.var += #rng bz.var
scoreboard players remove #d3x bz.var 40
scoreboard players operation #d3z bz.var = #pz bz.var
scoreboard players set #mod bz.var 81
function nameless:util/rng
scoreboard players operation #d3z bz.var += #rng bz.var
scoreboard players remove #d3z bz.var 40
execute if score #k bz.var matches 0 run function nameless:ch12/pos0
execute if score #k bz.var matches 1 run function nameless:ch12/pos1
execute if score #k bz.var matches 2 run function nameless:ch12/pos2
execute if score #k bz.var matches 3 run function nameless:ch12/pos3
execute if score #k bz.var matches 4 run function nameless:ch12/pos4
execute if score #k bz.var matches 5 run function nameless:ch12/pos5
execute if score #k bz.var matches 6 run function nameless:ch12/pos6
execute if score #k bz.var matches 7 run function nameless:ch12/pos7
execute if score #k bz.var matches 8 run function nameless:ch12/pos8
execute if score #k bz.var matches 9 run function nameless:ch12/pos9
execute if score #k bz.var matches 10 run function nameless:ch12/pos10
execute if score #k bz.var matches 11 run function nameless:ch12/pos11
