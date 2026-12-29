scoreboard players set #climb bz.var 0
execute positioned ~-3.5 ~4 ~-3.5 if entity @a[dx=6,dy=24,dz=6,gamemode=!spectator] run scoreboard players set #climb bz.var 1
execute positioned ~-1.6 ~2.9 ~-1.6 if entity @a[dx=2.2,dy=24,dz=2.2,gamemode=!spectator] run scoreboard players set #climb bz.var 1
execute if score @s bz.climb matches 1 positioned ~-4 ~2.0 ~-4 if entity @a[dx=7,dy=24,dz=7,gamemode=!spectator] run scoreboard players set #climb bz.var 1
execute if score #climb bz.var matches 1 run function nameless:fx/cap/climb
execute if score #climb bz.var matches 0 if score @s bz.climb matches 1 run function nameless:fx/cap/climb_end
