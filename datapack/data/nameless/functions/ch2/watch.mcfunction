function nameless:fig/spawn_watcher
scoreboard players set #mod bz.var 400
function nameless:util/rng
scoreboard players operation #wCool bz.var = #rng bz.var
scoreboard players add #wCool bz.var 500
