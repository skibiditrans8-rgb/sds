function nameless:core/enter_common
execute in nameless:missing run tp @a 0.5 64 13.5 180 0
scoreboard players set #amb bz.var 0
scoreboard players set #dk bz.var 0
effect give @a minecraft:instant_health 1 3 true
effect give @a minecraft:saturation 1 10 true
give @a minecraft:golden_apple 3
scoreboard players set #step bz.state 1
scoreboard players set #t bz.state 0
