tellraw @a {"text":"Restarting the chapter.","color":"gray"}
scoreboard players operation #rch bz.var = #chapter bz.state
execute if score #rch bz.var matches 1 run function nameless:ch1/restart
execute if score #rch bz.var matches 2 run function nameless:ch2/restart
execute if score #rch bz.var matches 3 run function nameless:ch3/restart
execute if score #rch bz.var matches 4 run function nameless:ch4/restart
execute if score #rch bz.var matches 5 run function nameless:ch5/restart
execute if score #rch bz.var matches 6 run function nameless:ch6/restart
execute if score #rch bz.var matches 7 run function nameless:ch7/restart
execute if score #rch bz.var matches 8 run function nameless:ch8/restart
execute if score #rch bz.var matches 9 run function nameless:ch9/restart
execute if score #rch bz.var matches 10 run function nameless:ch10/restart
execute if score #rch bz.var matches 11 run function nameless:ch11/restart
execute if score #rch bz.var matches 12 run function nameless:ch12/restart
execute if score #rch bz.var matches 13 run function nameless:ch13/restart
execute if score #rch bz.var matches 14 run function nameless:ch14/restart
