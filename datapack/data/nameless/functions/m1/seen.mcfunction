execute unless entity @s[tag=bz.seen] at @a[limit=1,sort=nearest] run playsound minecraft:entity.warden.heartbeat hostile @a ~ ~ ~ 1 0.7
tag @s add bz.seen
scoreboard players set @s bz.m1 0
