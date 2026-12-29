scoreboard players add @s bz.life 1
execute if score @s bz.life matches ..21 run function nameless:rig/gstep_run
execute if score @s bz.life matches 22 run tp @s 0.6 64 15.5 90 0
execute if score @s bz.life matches 22 run scoreboard players set @s bz.mode 0
execute if score @s bz.life matches 22 run scoreboard players set @s bz.hm 0
execute if score @s bz.life matches 23.. facing entity @a[limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
