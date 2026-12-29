particle minecraft:block minecraft:magenta_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 20 force
particle minecraft:block minecraft:black_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 20 force
execute as @a[limit=1,sort=nearest] at @s rotated ~ 0 positioned ^ ^ ^-6 if block ~ ~ ~ #nameless:passable if block ~ ~1 ~ #nameless:passable run tp @e[type=armor_stand,tag=bz.rb,tag=bz.m1hunt,limit=1] ~ ~ ~
execute at @s run playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1.4 0.5
scoreboard players set @s bz.life 60
