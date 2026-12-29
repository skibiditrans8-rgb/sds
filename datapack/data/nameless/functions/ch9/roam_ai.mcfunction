scoreboard players add @s bz.life 1
execute if score @s bz.life matches 800.. unless score @s bz.wp matches 2 run scoreboard players set @s bz.wp 2
execute if score @s bz.wp matches 0 if score #psafe bz.var matches 0 if entity @a[distance=..14] run function nameless:ch9/roam_hunt_on
execute if score @s bz.wp matches 0 if score #psafe bz.var matches 0 if score #pages bz.var matches 3.. if entity @a[distance=..18] run function nameless:ch9/roam_hunt_on
execute if score @s bz.wp matches 1 if score #psafe bz.var matches 1 run scoreboard players set @s bz.wp 0
execute if score @s bz.wp matches 0 facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run function nameless:ch9/fstep_walk
execute if score @s bz.wp matches 1 facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run function nameless:ch9/fstep_hunt
execute if score @s bz.wp matches 0 if score #moved bz.var matches 1 run scoreboard players set @s bz.mode 1
execute if score @s bz.wp matches 0 if score #moved bz.var matches 1 run scoreboard players set @s bz.hm 1
execute if score @s bz.wp matches 0 if score #moved bz.var matches 0 run scoreboard players set @s bz.mode 0
execute if score @s bz.wp matches 0 if score #moved bz.var matches 0 run scoreboard players set @s bz.hm 1
execute if score @s bz.wp matches 1 run scoreboard players set @s bz.mode 2
execute if score @s bz.wp matches 1 run scoreboard players set @s bz.hm 5
execute if score @s bz.wp matches 1 if entity @a[distance=..1.5] run function nameless:ch9/roam_hit
execute if score @s bz.wp matches 2 run function nameless:ch9/roam_fade
