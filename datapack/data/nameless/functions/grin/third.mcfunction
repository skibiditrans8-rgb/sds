scoreboard players set @s bz.mode 23
execute at @s positioned ^ ^1.6 ^1.8 run particle minecraft:sweep_attack ~ ~ ~ 0.3 0.2 0.3 0 3 force
playsound minecraft:entity.player.attack.sweep hostile @a ~ ~ ~ 2 0.55
scoreboard players operation #hitdmg bz.var = #gDmg bz.var
execute at @s positioned ^ ^ ^2 if entity @a[distance=..3.2] run function nameless:grin/hurt
