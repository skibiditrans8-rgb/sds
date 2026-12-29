function nameless:core/enter_common
execute in nameless:threshold run tp @a 0.5 64 -8.5 0 0
scoreboard players set #amb bz.var 5
scoreboard players set #dk bz.var 0
function nameless:levels/archive/unload
scoreboard players set #step bz.state 1
scoreboard players set #t bz.state 0
