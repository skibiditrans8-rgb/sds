scoreboard players add #t bz.state 1
scoreboard players operation #st bz.var = #step bz.state
execute if score #st bz.var matches 0 run function nameless:ch11/s0
execute if score #st bz.var matches 1 run function nameless:ch11/s1
