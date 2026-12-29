execute if score #gT bz.var matches 1 run execute at @s run function nameless:grin/burst_small
execute if score #gT bz.var matches 1 as @a[limit=1,sort=nearest] at @s rotated ~ 0 positioned ^ ^ ^-3 if block ~ ~ ~ #nameless:passable if block ~ ~1 ~ #nameless:passable positioned ~ 64 ~ run tp @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] ~ ~ ~
execute if score #gT bz.var matches 2 run execute at @s run function nameless:grin/burst_small
execute if score #gT bz.var matches 2 run scoreboard players set @s bz.mode 22
execute if score #gT bz.var matches 2 run scoreboard players set @s bz.hm 4
execute if score #gT bz.var matches 2 run playsound nameless:nameless.breath hostile @a ~ ~ ~ 2 0.5
execute if score #gT bz.var matches 2..11 run execute at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #gT bz.var matches 12 run scoreboard players set @s bz.mode 23
execute if score #gT bz.var matches 12 run execute at @s positioned ^ ^1.6 ^1.8 run particle minecraft:sweep_attack ~ ~ ~ 0.3 0.2 0.3 0 3 force
execute if score #gT bz.var matches 12 run playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 2 0.55
execute if score #gT bz.var matches 12 run scoreboard players set #hitdmg bz.var 11
execute if score #gT bz.var matches 12 at @s positioned ^ ^ ^2 if entity @a[distance=..3.2] run function nameless:grin/hurt
execute if score #gT bz.var matches 24.. run function nameless:grin/to11
