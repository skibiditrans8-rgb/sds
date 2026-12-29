execute unless entity @e[type=armor_stand,tag=bz.m1hunt] run function nameless:ch12/ev_ok
execute if score #ev bz.var matches 3 if entity @e[type=armor_stand,tag=bz.m1hunt,scores={bz.m1=1..2}] run scoreboard players set #ev bz.var 0
execute if score #evT bz.var matches 90 as @a at @s rotated ~ 0 positioned ^1 ^ ^-3 run playsound nameless:nameless.knock_one hostile @s ~ ~ ~ 1.5 0.9
execute if score #evT bz.var matches 170 as @a at @s rotated ~ 0 positioned ^-2 ^ ^-3 run playsound minecraft:block.gravel.step hostile @s ~ ~ ~ 1.5 0.7
execute if score #evT bz.var matches 240 as @a at @s rotated ~ 0 positioned ^2 ^ ^-3 run playsound nameless:nameless.breath hostile @s ~ ~ ~ 1.5 0.8
execute if score #evT bz.var matches 310 as @a at @s rotated ~ 0 positioned ^0 ^ ^-3 run playsound minecraft:entity.enderman.stare hostile @s ~ ~ ~ 1.5 0.5
execute if score #evT bz.var matches 380 as @a at @s rotated ~ 0 positioned ^-1 ^ ^-3 run playsound nameless:nameless.knock_one hostile @s ~ ~ ~ 1.5 0.7
execute if score #evT bz.var matches 440 as @a at @s rotated ~ 0 positioned ^1 ^ ^-3 run playsound nameless:nameless.moan hostile @s ~ ~ ~ 1.5 0.6
execute if score #evT bz.var matches 200 run effect give @a minecraft:darkness 4 0 true
execute if score #ev bz.var matches 3 if score #m20 bz.var matches 0 run title @a actionbar ["",{"text":"Do not look away  ","color":"gray"},{"score":{"name":"#left","objective":"bz.var"},"color":"red"},{"text":"s","color":"red"}]
execute if score #ev bz.var matches 3 if score #evT bz.var matches 500.. run function nameless:ch12/ev_ok
