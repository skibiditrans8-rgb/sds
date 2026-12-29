scoreboard players set #scT bz.var 0
scoreboard players set #mod bz.var 600
function nameless:util/rng
scoreboard players operation #scNext bz.var = #rng bz.var
scoreboard players add #scNext bz.var 400
scoreboard players set #mod bz.var 10
function nameless:util/rng
scoreboard players operation #sc bz.var = #rng bz.var
execute if score #sc bz.var matches 0 run function nameless:ch12/scare0
execute if score #sc bz.var matches 1 run function nameless:ch12/scare1
execute if score #sc bz.var matches 2 run function nameless:ch12/scare2
execute if score #sc bz.var matches 3 run function nameless:ch12/scare3
execute if score #sc bz.var matches 4 run function nameless:ch12/scare4
execute if score #sc bz.var matches 5 run function nameless:ch12/scare5
execute if score #sc bz.var matches 6 run function nameless:ch12/scare6
execute if score #sc bz.var matches 7 run function nameless:ch12/scare7
execute if score #sc bz.var matches 8 run function nameless:ch12/scare8
execute if score #sc bz.var matches 9 run function nameless:ch12/scare9
