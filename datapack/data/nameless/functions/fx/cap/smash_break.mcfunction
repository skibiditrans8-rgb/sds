scoreboard players set @s bz.smcd 0
execute positioned ^ ^1.4 ^0.7 if block ~ ~ ~ #nameless:smash_always run setblock ~ ~ ~ minecraft:air destroy
execute positioned ^ ^1.4 ^0.7 if block ~ ~ ~ #nameless:smash_near run setblock ~ ~ ~ minecraft:air destroy
execute positioned ^ ^0.4 ^0.7 if block ~ ~ ~ #nameless:smash_always run setblock ~ ~ ~ minecraft:air destroy
execute positioned ^ ^0.4 ^0.7 if block ~ ~ ~ #nameless:smash_near run setblock ~ ~ ~ minecraft:air destroy
execute if score #under bz.var matches 1 run setblock ~ ~-0.5 ~ minecraft:air destroy
playsound minecraft:entity.zombie.break_wooden_door hostile @a ~ ~ ~ 1.6 0.7
particle minecraft:explosion ^ ^1 ^0.8 0 0 0 0 1 force
