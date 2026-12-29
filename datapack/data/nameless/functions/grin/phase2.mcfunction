scoreboard players set #gPh bz.var 2
scoreboard players set #gDmg bz.var 11
scoreboard players set #gRec bz.var 8
scoreboard players set #gSt bz.var 10
scoreboard players set #gT bz.var 0
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] run function nameless:grin/shards
tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"I kept his voice. Listen.","color":"dark_purple"}]
schedule function nameless:grin/fake1 40t
