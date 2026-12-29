execute if score #gT bz.var matches 1 run scoreboard players set @s bz.mode 22
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.hm 4
execute if score #gT bz.var matches 1 run playsound minecraft:item.trident.throw hostile @a ~ ~ ~ 2 0.6
execute if score #gT bz.var matches ..9 run execute at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #gT bz.var matches ..9 run execute at @s unless entity @a[distance=..2.2] if block ^ ^0.5 ^0.6 #nameless:passable run tp @s ^ ^ ^0.35
execute if score #gT bz.var matches 10 run scoreboard players set @s bz.mode 23
execute if score #gT bz.var matches 10 run execute at @s positioned ^ ^1.6 ^1.8 run particle minecraft:sweep_attack ~ ~ ~ 0.3 0.2 0.3 0 3 force
execute if score #gT bz.var matches 10 run playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 2 0.55
execute if score #gT bz.var matches 10 run scoreboard players operation #hitdmg bz.var = #gDmg bz.var
execute if score #gT bz.var matches 10 run execute at @s positioned ^ ^ ^2 if entity @a[distance=..3.2] run function nameless:grin/hurt
execute if score #gT bz.var matches 16 run scoreboard players set @s bz.mode 22
execute if score #gT bz.var matches 17..21 run execute at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #gT bz.var matches 17..21 run execute at @s unless entity @a[distance=..2.2] if block ^ ^0.5 ^0.6 #nameless:passable run tp @s ^ ^ ^0.35
execute if score #gT bz.var matches 22 run scoreboard players set @s bz.mode 4
execute if score #gT bz.var matches 22 run execute at @s positioned ^ ^1.6 ^1.8 run particle minecraft:sweep_attack ~ ~ ~ 0.3 0.2 0.3 0 3 force
execute if score #gT bz.var matches 22 run playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 2 0.55
execute if score #gT bz.var matches 22 run scoreboard players operation #hitdmg bz.var = #gDmg bz.var
execute if score #gT bz.var matches 22 run execute at @s positioned ^ ^ ^2 if entity @a[distance=..3.2] run function nameless:grin/hurt
execute if score #gT bz.var matches 28 run scoreboard players set @s bz.mode 3
execute if score #gT bz.var matches 34 if score #gPh bz.var matches 3 run scoreboard players set @s bz.mode 22
execute if score #gT bz.var matches 35..39 if score #gPh bz.var matches 3 at @s unless entity @a[distance=..2.2] if block ^ ^0.5 ^0.6 #nameless:passable run tp @s ^ ^ ^0.35
execute if score #gT bz.var matches 40 if score #gPh bz.var matches 3 run function nameless:grin/third
execute if score #gT bz.var matches 30 if score #gPh bz.var matches ..2 run function nameless:grin/to11
execute if score #gT bz.var matches 46.. run function nameless:grin/to11
