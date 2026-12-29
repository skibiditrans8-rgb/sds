scoreboard players set #capU1 bz.var 0
scoreboard players set #capU2 bz.var 0
scoreboard players set #capU3 bz.var 0
scoreboard players set #capU4 bz.var 0
scoreboard players set #capU5 bz.var 0
scoreboard players set #capU6 bz.var 0
scoreboard players set #capU7 bz.var 0
scoreboard players set #capU8 bz.var 0
execute if score #capLast bz.var matches 1 run scoreboard players set #capU1 bz.var 1
execute if score #capLast bz.var matches 2 run scoreboard players set #capU2 bz.var 1
execute if score #capLast bz.var matches 3 run scoreboard players set #capU3 bz.var 1
execute if score #capLast bz.var matches 4 run scoreboard players set #capU4 bz.var 1
execute if score #capLast bz.var matches 5 run scoreboard players set #capU5 bz.var 1
execute if score #capLast bz.var matches 6 run scoreboard players set #capU6 bz.var 1
execute if score #capLast bz.var matches 7 run scoreboard players set #capU7 bz.var 1
execute if score #capLast bz.var matches 8 run scoreboard players set #capU8 bz.var 1
scoreboard players set #mod bz.var 8
function nameless:util/rng
scoreboard players operation #capV bz.var = #rng bz.var
scoreboard players add #capV bz.var 1
function nameless:fx/cap/skip
function nameless:fx/cap/skip
