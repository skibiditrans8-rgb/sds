particle minecraft:block minecraft:magenta_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 15 force
particle minecraft:block minecraft:black_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 15 force
playsound nameless:glitch.burst hostile @a ~ ~ ~ 1.2 1.3
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 positioned ^ ^ ^3 if block ~ ~ ~ #nameless:passable if block ~ ~1 ~ #nameless:passable run tp @s ~ ~ ~
