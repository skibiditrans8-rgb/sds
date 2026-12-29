execute unless entity @a[predicate=nameless:in_missing] run function nameless:ch13/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch13/respawn
function nameless:grin/music
execute if score #gSince bz.var matches ..11 run scoreboard players add #gSince bz.var 1
scoreboard players add #gFT bz.var 1
execute if score #gFT bz.var matches 160 run tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"when it jumps, get out of the circle. it gets stuck.","color":"light_purple"}]
execute if score #gFT bz.var matches 480 run tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"Your name is already fading.","color":"dark_purple"}]
execute if score #gFT bz.var matches 820 run tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"block the knife. your shield works.","color":"light_purple"}]
execute if score #gFT bz.var matches 1300 run tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"He screamed for you. You never came.","color":"dark_purple"}]
execute if score #gFT bz.var matches 2100 run tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"don't give up. please.","color":"light_purple"}]
execute if score #gFT bz.var matches 3000 run tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"Stay. There is room for you too.","color":"dark_purple"}]
execute as @e[type=interaction,tag=bz.ghit,limit=1] at @s if data entity @s attack run function nameless:grin/hit
execute as @e[type=item_display,tag=bz.kn] at @s run function nameless:grin/knife_step
execute if score #gPh bz.var matches 3 run function nameless:grin/haunt
execute if score #gShard bz.var matches 1.. run function nameless:grin/orbit
execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] run function nameless:ch13/reset_fight
