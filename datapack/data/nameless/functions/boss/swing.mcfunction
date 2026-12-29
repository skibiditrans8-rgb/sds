scoreboard players set @s bz.mode 4
scoreboard players set @s bz.hm 3
playsound nameless:boss.hit hostile @a ~ ~ ~ 2.2 0.7
execute if entity @a[distance=..4.2] run function nameless:boss/hurt_swipe
scoreboard players set #bSt bz.var 2
execute if score #bPh bz.var matches 1 run scoreboard players set #bT bz.var 14
execute if score #bPh bz.var matches 2 run scoreboard players set #bT bz.var 12
execute if score #bPh bz.var matches 3 run scoreboard players set #bT bz.var 10
execute if score #bPh bz.var matches 1 run scoreboard players set #bAtk bz.var 24
execute if score #bPh bz.var matches 2 run scoreboard players set #bAtk bz.var 20
execute if score #bPh bz.var matches 3 run scoreboard players set #bAtk bz.var 16
