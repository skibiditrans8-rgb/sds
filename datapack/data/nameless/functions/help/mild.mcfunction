scoreboard players add #mild bz.var 1
execute if score #mild bz.var matches 2.. run scoreboard players set #mild bz.var 0
execute if score #mild bz.var matches 1 run tellraw @a {"text":"Mild mode ON (quieter, no full-screen faces).","color":"green"}
execute if score #mild bz.var matches 0 run tellraw @a {"text":"Mild mode OFF.","color":"red"}
