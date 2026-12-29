scoreboard players operation #cv bz.var = #t bz.state
scoreboard players operation #cv bz.var %= #c8 bz.var
execute if score #cv bz.var matches 0..1 run scoreboard players set @s bz.mode 26
execute if score #cv bz.var matches 0..1 run scoreboard players set @s bz.hm 26
execute if score #cv bz.var matches 2..3 run scoreboard players set @s bz.mode 27
execute if score #cv bz.var matches 2..3 run scoreboard players set @s bz.hm 26
execute if score #cv bz.var matches 4..5 run scoreboard players set @s bz.mode 28
execute if score #cv bz.var matches 4..5 run scoreboard players set @s bz.hm 27
execute if score #cv bz.var matches 6..7 run scoreboard players set @s bz.mode 29
execute if score #cv bz.var matches 6..7 run scoreboard players set @s bz.hm 27
execute if score #cv bz.var matches 0 run tp @s ~0.16 ~ ~-0.1
execute if score #cv bz.var matches 1 run tp @s ~-0.16 ~ ~-0.1
execute if score #cv bz.var matches 2 run tp @s ~0.16 ~ ~0.1
execute if score #cv bz.var matches 3 run tp @s ~-0.16 ~ ~0.1
execute if score #cv bz.var matches 4 run tp @s ~0.16 ~ ~-0.1
execute if score #cv bz.var matches 5 run tp @s ~-0.16 ~ ~-0.1
execute if score #cv bz.var matches 6 run tp @s ~0.16 ~ ~0.1
execute if score #cv bz.var matches 7 run tp @s ~-0.16 ~ ~0.1
execute if score #t bz.state matches 60..140 at @s run tp @s ~ ~0.02 ~ ~19 0
execute at @s run particle minecraft:reverse_portal ~ ~2 ~ 0.6 1.4 0.6 0.05 12 force
execute if score #cv bz.var matches 0 at @s run particle minecraft:block minecraft:magenta_concrete ~ ~2 ~ 0.8 1.6 0.8 0 30 force
execute if score #cv bz.var matches 4 at @s run particle minecraft:block minecraft:black_concrete ~ ~2 ~ 0.8 1.6 0.8 0 30 force
