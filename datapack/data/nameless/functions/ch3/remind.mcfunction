scoreboard players set #t bz.state 0
execute if score #step bz.state matches 2 run title @a actionbar {"text":"The lanterns hide off the paths, deep in the forest. Listen for whispers. /trigger bz.help","color":"yellow"}
execute if score #step bz.state matches 2 run function nameless:ch3/dirhint
execute if score #step bz.state matches 3 run title @a actionbar {"text":"The way on is to the north, through the gate.","color":"yellow"}
