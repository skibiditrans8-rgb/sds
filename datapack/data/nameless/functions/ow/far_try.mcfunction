scoreboard players set #found bz.var 0
execute if score #sWhich bz.var matches 1 positioned over motion_blocking_no_leaves align xyz positioned ~0.5 ~ ~0.5 unless entity @e[type=marker,tag=bz.trail,distance=..48] unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava unless block ~ ~-1 ~ #minecraft:logs run function nameless:ow/camp_build
execute if score #sWhich bz.var matches 2 positioned over motion_blocking_no_leaves align xyz positioned ~0.5 ~ ~0.5 unless entity @e[type=marker,tag=bz.trail,distance=..48] unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava unless block ~ ~-1 ~ #minecraft:logs run function nameless:ow/door_build
execute if score #found bz.var matches 1 run function nameless:ow/far_done
execute if score #found bz.var matches 0 run function nameless:ow/far_next
