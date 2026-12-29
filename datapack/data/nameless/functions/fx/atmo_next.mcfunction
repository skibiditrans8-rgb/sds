scoreboard players set #mod bz.var 900
function nameless:util/rng
scoreboard players operation #atmT bz.var = #rng bz.var
scoreboard players add #atmT bz.var 700
scoreboard players set #mod bz.var 8
function nameless:util/rng
execute if score #rng bz.var matches 0..3 run function nameless:fx/atmo_cave
execute if score #rng bz.var matches 4..5 run function nameless:fx/atmo_whisper
execute if score #rng bz.var matches 6 run function nameless:fx/atmo_far
execute if score #rng bz.var matches 7 run function nameless:fx/atmo_knock
