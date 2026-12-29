scoreboard players add #p4 bz.var 1
execute if score #p4 bz.var matches 7.. run scoreboard players set #p4 bz.var 0
execute if score #p4 bz.var matches 0 run data modify entity @e[type=text_display,tag=bz.ped4,limit=1] text set value '{"text":"?","color":"gray","bold":true}'
execute if score #p4 bz.var matches 1 run data modify entity @e[type=text_display,tag=bz.ped4,limit=1] text set value '{"text":"A","color":"gold","bold":true}'
execute if score #p4 bz.var matches 2 run data modify entity @e[type=text_display,tag=bz.ped4,limit=1] text set value '{"text":"H","color":"gold","bold":true}'
execute if score #p4 bz.var matches 3 run data modify entity @e[type=text_display,tag=bz.ped4,limit=1] text set value '{"text":"I","color":"gold","bold":true}'
execute if score #p4 bz.var matches 4 run data modify entity @e[type=text_display,tag=bz.ped4,limit=1] text set value '{"text":"J","color":"gold","bold":true}'
execute if score #p4 bz.var matches 5 run data modify entity @e[type=text_display,tag=bz.ped4,limit=1] text set value '{"text":"O","color":"gold","bold":true}'
execute if score #p4 bz.var matches 6 run data modify entity @e[type=text_display,tag=bz.ped4,limit=1] text set value '{"text":"S","color":"gold","bold":true}'
execute as @a at @s run playsound nameless:world.tick block @s ~ ~ ~ 1.0 1.4
particle minecraft:soul_fire_flame -1.5 66.0 8.5 0.2 0.2 0.2 0.01 6 force
scoreboard players add #pedClicks bz.var 1
function nameless:ch10/check
