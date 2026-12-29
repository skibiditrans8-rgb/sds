scoreboard players set #mod bz.var 8
function nameless:util/rng
scoreboard players operation #capV bz.var = #rng bz.var
scoreboard players add #capV bz.var 1
function nameless:fx/cap/skip
function nameless:fx/cap/skip
scoreboard players set #capBad bz.var 0
execute if score #capV bz.var matches 1 if score #capU1 bz.var matches 1 run scoreboard players set #capBad bz.var 1
execute if score #capV bz.var matches 2 if score #capU2 bz.var matches 1 run scoreboard players set #capBad bz.var 1
execute if score #capV bz.var matches 3 if score #capU3 bz.var matches 1 run scoreboard players set #capBad bz.var 1
execute if score #capV bz.var matches 4 if score #capU4 bz.var matches 1 run scoreboard players set #capBad bz.var 1
execute if score #capV bz.var matches 5 if score #capU5 bz.var matches 1 run scoreboard players set #capBad bz.var 1
execute if score #capV bz.var matches 6 if score #capU6 bz.var matches 1 run scoreboard players set #capBad bz.var 1
execute if score #capV bz.var matches 7 if score #capU7 bz.var matches 1 run scoreboard players set #capBad bz.var 1
execute if score #capV bz.var matches 8 if score #capU8 bz.var matches 1 run scoreboard players set #capBad bz.var 1
execute if score #capBad bz.var matches 1 run function nameless:fx/cap/bag_reset
execute if score #capV bz.var matches 1 run scoreboard players set #capU1 bz.var 1
execute if score #capV bz.var matches 2 run scoreboard players set #capU2 bz.var 1
execute if score #capV bz.var matches 3 run scoreboard players set #capU3 bz.var 1
execute if score #capV bz.var matches 4 run scoreboard players set #capU4 bz.var 1
execute if score #capV bz.var matches 5 run scoreboard players set #capU5 bz.var 1
execute if score #capV bz.var matches 6 run scoreboard players set #capU6 bz.var 1
execute if score #capV bz.var matches 7 run scoreboard players set #capU7 bz.var 1
execute if score #capV bz.var matches 8 run scoreboard players set #capU8 bz.var 1
scoreboard players operation #capLast bz.var = #capV bz.var
