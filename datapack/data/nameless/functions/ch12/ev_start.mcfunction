scoreboard players set #evW bz.var 0
scoreboard players set #c4 bz.var 4
scoreboard players set #c10 bz.var 10
scoreboard players set #c20 bz.var 20
function nameless:ch12/pace
scoreboard players set #mod bz.var 2400
function nameless:util/rng
scoreboard players operation #evNext bz.var = #rng bz.var
scoreboard players add #evNext bz.var 4200
scoreboard players operation #evNext bz.var *= #hpace bz.var
scoreboard players operation #evNext bz.var /= #c100 bz.var
execute if score #huntT bz.var matches 1200.. run scoreboard players remove #huntT bz.var 1200
scoreboard players set #mod bz.var 3
function nameless:util/rng
scoreboard players operation #ev bz.var = #evLast bz.var
scoreboard players operation #ev bz.var += #rng bz.var
scoreboard players operation #ev bz.var %= #c4 bz.var
scoreboard players add #ev bz.var 1
scoreboard players operation #evLast bz.var = #ev bz.var
scoreboard players set #evT bz.var 0
kill @e[type=armor_stand,tag=bz.m1watch]
execute as @a at @s run playsound minecraft:block.sculk_shrieker.shriek hostile @s ~ ~ ~ 0.5 0.6
execute if score #ev bz.var matches 1 run function nameless:ch12/ev1_start
execute if score #ev bz.var matches 2 run function nameless:ch12/ev2_start
execute if score #ev bz.var matches 3 run function nameless:ch12/ev3_start
execute if score #ev bz.var matches 4 run function nameless:ch12/ev4_start
