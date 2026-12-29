scoreboard players set #smash bz.var 0
execute if dimension minecraft:overworld run function nameless:fx/cap/smash_look
execute if score #smash bz.var matches 0 run scoreboard players set @s bz.smcd 0
execute if score #smash bz.var matches 1 run scoreboard players add @s bz.smcd 1
execute if score #smash bz.var matches 1 if score @s bz.smcd matches 1 run playsound minecraft:entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 1.6 0.6
execute if score #smash bz.var matches 1 if score @s bz.smcd matches 5 run playsound minecraft:entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 1.6 0.5
execute if score #smash bz.var matches 1 if score @s bz.smcd matches 9.. run function nameless:fx/cap/smash_break
