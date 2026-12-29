scoreboard players add #evT bz.var 1
scoreboard players operation #m10 bz.var = #evT bz.var
scoreboard players operation #m10 bz.var %= #c10 bz.var
scoreboard players operation #m20 bz.var = #evT bz.var
scoreboard players operation #m20 bz.var %= #c20 bz.var
scoreboard players operation #left bz.var = #evLen bz.var
scoreboard players operation #left bz.var -= #evT bz.var
scoreboard players operation #left bz.var /= #c20 bz.var
execute if score #ev bz.var matches 1 run function nameless:ch12/ev1
execute if score #ev bz.var matches 2 run function nameless:ch12/ev2
execute if score #ev bz.var matches 3 run function nameless:ch12/ev3
execute if score #ev bz.var matches 4 run function nameless:ch12/ev4
