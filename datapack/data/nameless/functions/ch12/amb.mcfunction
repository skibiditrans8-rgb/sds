scoreboard players set #wldT bz.var 0
function nameless:ch12/pace
scoreboard players set #mod bz.var 700
function nameless:util/rng
scoreboard players operation #wldNext bz.var = #rng bz.var
scoreboard players add #wldNext bz.var 900
scoreboard players operation #wldNext bz.var *= #pace bz.var
scoreboard players operation #wldNext bz.var /= #c100 bz.var
scoreboard players operation #mod bz.var = #stage bz.var
scoreboard players add #mod bz.var 4
function nameless:util/rng
execute if score #rng bz.var matches 0 run function nameless:ch12/amb0
execute if score #rng bz.var matches 1 run function nameless:ch12/amb1
execute if score #rng bz.var matches 2 run function nameless:ch12/amb2
execute if score #rng bz.var matches 3 run function nameless:ch12/amb3
execute if score #rng bz.var matches 4 run function nameless:ch12/amb4
execute if score #rng bz.var matches 5 run function nameless:ch12/amb5
execute if score #rng bz.var matches 6 run function nameless:ch12/amb6
execute if score #rng bz.var matches 7 run function nameless:ch12/amb7
execute if score #rng bz.var matches 8 run function nameless:ch12/amb8
