execute store result score #aPz bz.var run data get entity @a[limit=1] Pos[2] 1
execute if score #aPz bz.var matches ..54 run scoreboard players set #cp bz.var 0
execute if score #aPz bz.var matches 55..99 run scoreboard players set #cp bz.var 1
execute if score #aPz bz.var matches 100..131 run scoreboard players set #cp bz.var 2
execute if score #aPz bz.var matches 132.. run scoreboard players set #cp bz.var 3
