scoreboard players operation #boNow bz.var = #bo bz.var
execute if score #boNow bz.var matches 0 run function nameless:ch9/bo_warn
execute if score #boNow bz.var matches 1 run function nameless:ch9/bo_dark
execute if score #boNow bz.var matches 2 run function nameless:ch9/bo_end
