scoreboard players remove #roomT bz.var 1
execute if score #roomT bz.var matches ..0 at @e[type=marker,tag=bz.roomh,limit=1] run function nameless:m1/make_room
execute if score #roomT bz.var matches ..0 run kill @e[type=marker,tag=bz.roomh]
