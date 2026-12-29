scoreboard players add #seq bz.var 1
scoreboard players set #t bz.state 0
scoreboard players set #mel bz.var 0
stopsound @a record nameless:music.box_full
execute if score #seq bz.var matches 1 run title @a actionbar {"text":"♪ ●○○○○○","color":"aqua"}
execute if score #seq bz.var matches 2 run title @a actionbar {"text":"♪ ●●○○○○","color":"aqua"}
execute if score #seq bz.var matches 3 run title @a actionbar {"text":"♪ ●●●○○○","color":"aqua"}
execute if score #seq bz.var matches 4 run title @a actionbar {"text":"♪ ●●●●○○","color":"aqua"}
execute if score #seq bz.var matches 5 run title @a actionbar {"text":"♪ ●●●●●○","color":"aqua"}
execute if score #seq bz.var matches 6 run title @a actionbar {"text":"♪ ●●●●●●","color":"aqua"}
execute if score #seq bz.var matches 6.. run function nameless:ch9/solved
