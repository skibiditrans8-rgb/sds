scoreboard players set #smnear bz.var 0
execute if entity @a[distance=..6,gamemode=!spectator,gamemode=!creative] run scoreboard players set #smnear bz.var 1
execute positioned ^ ^1.4 ^0.7 if block ~ ~ ~ #nameless:smash_always run scoreboard players set #smash bz.var 1
execute if score #smnear bz.var matches 1 positioned ^ ^1.4 ^0.7 if block ~ ~ ~ #nameless:smash_near run scoreboard players set #smash bz.var 1
execute positioned ^ ^0.4 ^0.7 if block ~ ~ ~ #nameless:smash_always run scoreboard players set #smash bz.var 1
execute if score #smnear bz.var matches 1 positioned ^ ^0.4 ^0.7 if block ~ ~ ~ #nameless:smash_near unless block ~ ~2 ~ #nameless:passable run scoreboard players set #smash bz.var 1
scoreboard players set #under bz.var 0
execute positioned ~-1 ~-3.5 ~-1 if entity @a[dx=1,dy=2,dz=1,gamemode=!spectator,gamemode=!creative] run scoreboard players set #under bz.var 1
execute if score #under bz.var matches 1 if block ~ ~-0.5 ~ #nameless:smash_near run scoreboard players set #smash bz.var 1
execute if score #under bz.var matches 1 if block ~ ~-0.5 ~ #nameless:smash_always run scoreboard players set #smash bz.var 1
