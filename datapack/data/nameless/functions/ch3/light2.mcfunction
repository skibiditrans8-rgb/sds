scoreboard players set #lamp2 bz.var 1
scoreboard players add #lamps bz.var 1
scoreboard players set #cp bz.var 2
scoreboard players set #t bz.state 0
setblock 51 66 112 minecraft:ochre_froglight
tag @e[type=marker,tag=bz.lamp2] add bz.lit
particle minecraft:flame 51.5 67.2 112.5 0.4 0.4 0.4 0.03 60 force
execute as @a at @s run playsound nameless:world.lantern block @s ~ ~ ~ 1.0 1.0
execute if score #lamps bz.var matches 1 run function nameless:ch3/mem1
execute if score #lamps bz.var matches 2 run function nameless:ch3/mem2
execute if score #lamps bz.var matches 3 run function nameless:ch3/mem3
