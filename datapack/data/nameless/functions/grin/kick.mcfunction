execute if score #gT bz.var matches 1 run scoreboard players set @s bz.mode 17
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.hm 4
execute if score #gT bz.var matches 1 run playsound minecraft:entity.ravager.attack hostile @a ~ ~ ~ 2.4 0.5
execute if score #gT bz.var matches ..8 run execute at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #gT bz.var matches ..8 run execute at @s unless entity @a[distance=..2.2] if block ^ ^0.5 ^0.6 #nameless:passable run tp @s ^ ^ ^0.35
execute if score #gT bz.var matches 9 run scoreboard players set @s bz.mode 21
execute if score #gT bz.var matches 9 run scoreboard players set @s bz.hm 3
execute if score #gT bz.var matches 9 run playsound minecraft:entity.player.attack.knockback hostile @a ~ ~ ~ 2.4 0.5
execute if score #gT bz.var matches 9 at @s positioned ^ ^ ^2 if entity @a[distance=..3.4] run function nameless:grin/kick_hit
execute if score #gT bz.var matches 20.. run function nameless:grin/to11
