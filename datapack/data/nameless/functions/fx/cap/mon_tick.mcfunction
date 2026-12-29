execute if score @s bz.id matches 1..4 run scoreboard players add @s bz.life 1
execute if score @s bz.id matches 0 facing entity @a[limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score @s bz.id matches 1..4 facing entity @a[limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
scoreboard players set #climb bz.var 0
scoreboard players set #smash bz.var 0
execute if score @s bz.id matches 1..4 run function nameless:fx/cap/climb_check
execute if score #climb bz.var matches 0 if score @s bz.id matches 1..4 at @s unless entity @a[distance=..1.7] run function nameless:fx/cap/smash
execute if score #climb bz.var matches 0 if score #smash bz.var matches 0 if score @s bz.id matches 1 run function nameless:rig/gstep_walk
execute if score #climb bz.var matches 0 if score #smash bz.var matches 0 if score @s bz.id matches 2 run function nameless:rig/gstep_hunt
execute if score #climb bz.var matches 0 if score #smash bz.var matches 0 if score @s bz.id matches 3 run function nameless:rig/gstep_run
execute if score #climb bz.var matches 0 if score #smash bz.var matches 0 if score @s bz.id matches 4 run function nameless:rig/gstep_crawl
execute if score @s bz.id matches 6 run function nameless:rig/gstep_run
execute if score @s bz.id matches 6 run scoreboard players add @s bz.life 1
execute if score @s bz.id matches 1..4 if entity @a[distance=..1.7] run function nameless:fx/cap/grab
execute if score @s bz.id matches 1..4 if score @s bz.climb matches 1 if entity @a[distance=..3.0] run function nameless:fx/cap/grab
execute if score @s bz.id matches 1..4 if score @s bz.life matches 520.. run function nameless:fx/cap/grab
execute if score @s bz.id matches 6 if score @s bz.life matches 75.. run function nameless:rig/remove
