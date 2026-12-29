execute facing entity @a[limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #step bz.state matches 2 if score #loop bz.var matches 4 if score @s bz.mode matches 16 if entity @a[distance=..11] run function nameless:ch7/stander_ready
execute if score @s bz.mode matches 2 run function nameless:ch7/stander_dash
execute if score #step bz.state matches 2 if score #loop bz.var matches 4 if entity @a[distance=..3.2] run function nameless:ch7/stander_gone
