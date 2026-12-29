scoreboard players set #bSt bz.var 6
scoreboard players set #bT bz.var 70
scoreboard players set #bAtk bz.var 20
scoreboard players set #bDash bz.var 120
scoreboard players set #bFire bz.var 50
scoreboard players set #bLeap bz.var 90
scoreboard players set #bScr bz.var 45
effect give @a minecraft:darkness 4 0 true
effect give @a minecraft:regeneration 6 2 true
execute as @a at @s run playsound nameless:boss.roar hostile @s ~ ~ ~ 1.5 0.8
tellraw @a {"text":"He rises again — faster than before.","color":"dark_red","italic":true}
