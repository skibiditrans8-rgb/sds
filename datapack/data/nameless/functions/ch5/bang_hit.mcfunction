playsound nameless:world.bars_hit hostile @a 31.5 65.5 79.5 3.5 1
particle minecraft:block minecraft:iron_block 31.5 65.5 79.5 0.4 0.8 0.9 0.05 12
particle minecraft:crit 31.0 65.5 79.5 0.2 0.6 0.8 0.3 6
execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~1.1 ~0.6
