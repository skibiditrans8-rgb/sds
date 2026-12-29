data remove entity @e[type=minecraft:interaction,tag=bz.fbme,limit=1] attack
tag @s add bz.fbback
scoreboard players set @s bz.life 0
playsound minecraft:entity.player.attack.knockback player @a ~ ~ ~ 2 0.8
playsound minecraft:item.shield.block player @a ~ ~ ~ 2 1.2
playsound minecraft:entity.ghast.hurt hostile @a ~ ~ ~ 1.6 1.5
particle minecraft:explosion ~ ~ ~ 0.2 0.2 0.2 0 2 force
particle minecraft:end_rod ~ ~ ~ 0.1 0.1 0.1 0.15 20 force
title @a actionbar {"text":"You struck it back!","color":"gold"}
