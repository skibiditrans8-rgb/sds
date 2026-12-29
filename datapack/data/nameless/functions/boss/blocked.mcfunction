function nameless:boss/axe_hit
function nameless:boss/shield_wear
playsound minecraft:item.shield.block player @a ~ ~ ~ 2 0.7
particle minecraft:crit ~ ~1.2 ~ 0.4 0.4 0.4 0.4 18 force
scoreboard players set @s bz.bt 0
title @a actionbar {"text":"Blocked! Your shield is stunned.","color":"gold"}
