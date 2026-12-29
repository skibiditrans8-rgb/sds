scoreboard players remove #tleft bz.var 1
execute if score #tleft bz.var matches ..0 run function nameless:ch12/expire
execute if score #tleft bz.var matches 1.. run function nameless:ch12/search
