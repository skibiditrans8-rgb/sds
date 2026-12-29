scoreboard players set #deskT bz.var 0
function nameless:ch12/pace
scoreboard players set #mod bz.var 600
function nameless:util/rng
scoreboard players operation #deskNext bz.var = #rng bz.var
scoreboard players add #deskNext bz.var 1100
scoreboard players operation #deskNext bz.var *= #pace bz.var
scoreboard players operation #deskNext bz.var /= #c100 bz.var
execute if score #stage bz.var matches 0 run nameless fx @a desk 0
execute if score #stage bz.var matches 1 run nameless fx @a desk 1
execute if score #stage bz.var matches 2 run nameless fx @a desk 2
execute if score #stage bz.var matches 3 run nameless fx @a desk 3
execute if score #stage bz.var matches 4 run nameless fx @a desk 4
execute if score #stage bz.var matches 5 run nameless fx @a desk 5
