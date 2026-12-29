function nameless:boss/hurt_dash
scoreboard players set #bSt bz.var 2
scoreboard players set #bT bz.var 24
scoreboard players set #bAtk bz.var 15
execute if score #bPh bz.var matches 1 run scoreboard players set #bDash bz.var 300
execute if score #bPh bz.var matches 2 run scoreboard players set #bDash bz.var 300
execute if score #bPh bz.var matches 3 run scoreboard players set #bDash bz.var 200
