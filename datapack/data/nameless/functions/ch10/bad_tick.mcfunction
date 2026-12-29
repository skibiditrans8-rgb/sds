scoreboard players add #bdT bz.var 1
execute if score #bdP bz.var matches 0 run function nameless:ch10/bad_rise
execute if score #bdP bz.var matches 1 run function nameless:ch10/bad_walk
execute if score #bdP bz.var matches 2 run function nameless:ch10/bad_lift
execute if score #bdP bz.var matches 3 run function nameless:ch10/bad_open
execute if score #bdP bz.var matches 4 run function nameless:ch10/bad_bite
execute if score #bdP bz.var matches 2..4 at @a[limit=1] run tp @e[type=marker,tag=bz.freezespot] ~ ~ ~
