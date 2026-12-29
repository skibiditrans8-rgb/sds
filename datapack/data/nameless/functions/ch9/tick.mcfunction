scoreboard players add #t bz.state 1
scoreboard players operation #st bz.var = #step bz.state
execute if score #st bz.var matches 0 run function nameless:ch9/s0
execute if score #st bz.var matches 1 run function nameless:ch9/s1
execute if score #st bz.var matches 2 run function nameless:ch9/s2
execute if score #st bz.var matches 3 run function nameless:ch9/s3
execute if score #st bz.var matches 4 run function nameless:ch9/s4
execute if score #st bz.var matches 5 run function nameless:ch9/s5
execute if score #st bz.var matches 6 run function nameless:ch9/s6
