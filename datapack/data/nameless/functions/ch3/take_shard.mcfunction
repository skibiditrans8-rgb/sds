scoreboard players set #step bz.state 4
scoreboard players set #t bz.state 0
kill @e[tag=bz.shard_o]
tellraw @a ["",{"text":"✦ Recovered letter of the name ","color":"aqua"},{"text":"(2/6): ","color":"gray"},{"text":"O","color":"gold","bold":true}]
execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 1.0
particle minecraft:end_rod 0.5 65.2 173.5 0.3 0.4 0.3 0.05 40 force
