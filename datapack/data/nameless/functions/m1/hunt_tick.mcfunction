scoreboard players add @s bz.life 1
execute if score @s bz.cd matches 1.. run scoreboard players remove @s bz.cd 1
execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if entity @s[tag=bz.m1fake] if score @s bz.m1 matches 1 at @s if entity @a[distance=..3.0] run function nameless:m1/vanish
execute if score @s bz.m1 matches 0 at @s run function nameless:m1/h_stare
execute if score @s bz.m1 matches 1 at @s run function nameless:m1/h_run
execute if score @s bz.m1 matches 2 at @s run function nameless:m1/h_slash
execute if score @s bz.m1 matches 4 at @s run function nameless:m1/h_creep
execute if score @s bz.m1 matches 5 at @s run function nameless:m1/h_closer
execute at @s run tp @e[type=interaction,tag=bz.m1box,limit=1] ~ ~ ~
execute if data entity @e[type=interaction,tag=bz.m1box,limit=1] attack at @s run function nameless:m1/h_hurt
execute if score @s bz.life matches 700.. at @s run function nameless:m1/vanish
execute unless entity @a[distance=..64] at @s run function nameless:m1/vanish
