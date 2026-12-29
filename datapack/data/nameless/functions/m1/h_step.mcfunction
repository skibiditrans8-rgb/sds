scoreboard players set #cl bz.var 0
execute at @s run function nameless:fx/cap/smash_now
particle minecraft:block minecraft:magenta_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 8 force
particle minecraft:block minecraft:black_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 8 force
playsound minecraft:block.sculk.step hostile @a ~ ~ ~ 2 0.5
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 positioned ^ ^ ^2.5 positioned ~ ~0 ~ if block ~ ~ ~ #nameless:passable if block ~ ~1 ~ #nameless:passable unless block ~ ~-1 ~ #nameless:passable run tp @s ~ ~ ~
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 positioned ^ ^ ^2.5 positioned ~ ~1 ~ if block ~ ~ ~ #nameless:passable if block ~ ~1 ~ #nameless:passable unless block ~ ~-1 ~ #nameless:passable run tp @s ~ ~ ~
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 positioned ^ ^ ^2.5 positioned ~ ~-1 ~ if block ~ ~ ~ #nameless:passable if block ~ ~1 ~ #nameless:passable unless block ~ ~-1 ~ #nameless:passable run tp @s ~ ~ ~
