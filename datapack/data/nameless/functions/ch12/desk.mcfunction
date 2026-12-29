scoreboard players set #deskT bz.var 0
scoreboard players set #mod bz.var 2400
function nameless:util/rng
scoreboard players operation #deskNext bz.var = #rng bz.var
scoreboard players add #deskNext bz.var 2400
nameless fx @a desk
