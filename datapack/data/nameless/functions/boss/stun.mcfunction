scoreboard players set #bSt bz.var 5
scoreboard players set #bT bz.var 40
scoreboard players set #bFightT bz.var 0
execute if score #bPh bz.var matches 1 run scoreboard players set #bGoal bz.var 400
execute if score #bPh bz.var matches 2 run scoreboard players set #bGoal bz.var 200
execute if score #bPh bz.var matches 3 run scoreboard players set #bGoal bz.var 0
kill @e[type=item_display,tag=bz.fb]
kill @e[type=minecraft:interaction,tag=bz.fbx]
kill @e[type=marker,tag=bz.lmark]
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run tp @s ~ 64 ~
execute as @a at @s run playsound nameless:boss.stun hostile @s ~ ~ ~ 1.2 1.0
title @a actionbar {"text":"The light holds him — strike NOW! Jump and hit on the way down!","color":"gold"}
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:end_rod ~ ~1.5 ~ 0.6 1 0.6 0.08 40 force
