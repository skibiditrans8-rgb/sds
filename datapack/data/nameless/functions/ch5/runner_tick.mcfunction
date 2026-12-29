scoreboard players add @s bz.life 1
execute as @e[type=marker,tag=bz.crumb] if score @s bz.id = #rnext bz.var run tag @s add bz.crumbR
execute if entity @e[type=marker,tag=bz.crumbR] facing entity @e[type=marker,tag=bz.crumbR,limit=1] feet positioned ^ ^ ^0.42 run tp @s ~ ~ ~ ~ 0
execute unless entity @e[type=marker,tag=bz.crumbR] if score #rnext bz.var > #crumbN bz.var facing entity @a[limit=1] feet positioned ^ ^ ^0.42 run tp @s ~ ~ ~ ~ 0
execute unless entity @e[type=marker,tag=bz.crumbR] if score #rnext bz.var <= #crumbN bz.var run scoreboard players add #rnext bz.var 1
execute at @s as @e[type=marker,tag=bz.crumbR,distance=..0.6] run scoreboard players add #rnext bz.var 1
tag @e[type=marker,tag=bz.crumbR] remove bz.crumbR
execute at @s if entity @a[distance=..1.7] run function nameless:ch5/runner_hit
execute if score @s bz.life matches 300.. run function nameless:ch5/runner_hit
