scoreboard players set #smash bz.var 0
execute if dimension minecraft:overworld run function nameless:fx/cap/smash_look
execute if score #smash bz.var matches 1 run function nameless:fx/cap/smash_break
