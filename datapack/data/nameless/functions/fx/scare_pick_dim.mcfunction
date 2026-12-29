scoreboard players set #mod bz.var 8
function nameless:util/rng
scoreboard players operation #pick bz.var = #rng bz.var
execute if score #pick bz.var = #lastPick bz.var run scoreboard players add #pick bz.var 1
execute if score #pick bz.var matches 8.. run scoreboard players set #pick bz.var 0
scoreboard players operation #lastPick bz.var = #pick bz.var
execute if score #pick bz.var matches 0 run function nameless:fx/s/peek
execute if score #pick bz.var matches 1 run function nameless:fx/s/peek
execute if score #pick bz.var matches 2 run function nameless:fx/s/eyes
execute if score #pick bz.var matches 3 run function nameless:fx/s/footsteps
execute if score #pick bz.var matches 4 run function nameless:fx/s/knock
execute if score #pick bz.var matches 5 run function nameless:fx/s/heart
execute if score #pick bz.var matches 6 run function nameless:fx/s/moan
execute if score #pick bz.var matches 7 run function nameless:fx/s/circle
