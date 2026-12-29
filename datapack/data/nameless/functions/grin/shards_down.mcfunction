kill @e[type=marker,tag=bz.orb]
kill @e[type=marker,tag=bz.lmk]
kill @e[type=marker,tag=bz.er]
scoreboard players add #gDmg bz.var 1
scoreboard players set #gRec bz.var 5
scoreboard players set #gSt bz.var 5
scoreboard players set #gT bz.var 0
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] run tp @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] ~ 64 ~
execute as @a at @s run playsound minecraft:entity.warden.death hostile @s ~ ~ ~ 1 1.4
tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"NO. THOSE WERE MINE.","color":"dark_purple"}]
