scoreboard players add #hAtk bz.var 1
execute if score #hAtk bz.var matches 1 run scoreboard players set @s bz.mode 22
execute if score #hAtk bz.var matches 1 run playsound minecraft:item.trident.throw hostile @a ~ ~ ~ 1 1.7
execute if score #hAtk bz.var matches 4 run scoreboard players set @s bz.mode 23
execute if score #hAtk bz.var matches 4 run playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 1.4 0.7
execute if score #hAtk bz.var matches 4 positioned ^ ^1.2 ^1.4 run particle minecraft:sweep_attack ~ ~ ~ 0 0 0 0 1 force
execute if score #hAtk bz.var matches 4 run damage @p[distance=..3.4] 9 nameless:knife by @s
execute if score #hAtk bz.var matches 6 run scoreboard players set @s bz.mode 4
execute if score #hAtk bz.var matches 8 run scoreboard players set @s bz.mode 3
execute if score #hAtk bz.var matches 11.. run function nameless:m1/h_after
