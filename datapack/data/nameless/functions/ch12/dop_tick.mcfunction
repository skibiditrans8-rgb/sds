scoreboard players add @s bz.life 1
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if entity @a[distance=..7] run function nameless:ch12/dop_gone
execute if score @s bz.life matches 240.. run function nameless:ch12/dop_gone
