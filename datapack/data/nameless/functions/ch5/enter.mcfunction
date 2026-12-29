function nameless:core/enter_common
execute in nameless:collapse run tp @a 0.5 64 0.5 0 0
scoreboard players set #amb bz.var 2
scoreboard players set #dk bz.var 0
function nameless:ch5/noise_sync
scoreboard players set #step bz.state 1
scoreboard players set #t bz.state 0
