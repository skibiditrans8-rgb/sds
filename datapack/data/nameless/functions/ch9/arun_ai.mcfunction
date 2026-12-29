scoreboard players add @s bz.life 1
execute if score @s bz.wp matches 0 facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run function nameless:ch9/fstep_run
execute if score @s bz.wp matches 1 run function nameless:ch9/fstep_run
execute if score @s bz.wp matches 0 if entity @a[distance=..4.4] run function nameless:ch9/arun_near
execute if score @s bz.wp matches 1 unless entity @a[distance=..16] run function nameless:ch9/arun_gone
execute if score @s bz.life matches 220.. run function nameless:ch9/arun_gone
