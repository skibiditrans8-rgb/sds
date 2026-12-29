scoreboard players set #bSt bz.var 16
execute if score #bPh bz.var matches 1 run scoreboard players set #bT bz.var 30
execute if score #bPh bz.var matches 2 run scoreboard players set #bT bz.var 26
execute if score #bPh bz.var matches 3 run scoreboard players set #bT bz.var 22
scoreboard players set @s bz.mode 13
scoreboard players set @s bz.hm 11
playsound minecraft:entity.warden.sonic_charge hostile @a ~ ~ ~ 3 0.8
playsound nameless:nameless.breath hostile @a ~ ~ ~ 2.5 0.55
