execute unless entity @a[predicate=nameless:in_mistwood] run function nameless:ch3/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch3/respawn
function nameless:fx/keep_dark
execute if score #t bz.state matches 2 run kill @e[type=armor_stand,tag=bz.angel]
execute if score #t bz.state matches 2 run scoreboard players set #angel bz.var 0
execute if score #t bz.state matches 2 run function nameless:fx/scares_off
execute if score #t bz.state matches 2 run function nameless:haunt/clear
execute if score #t bz.state matches 60 run tellraw @a ["",{"text":"<???> ","color":"dark_gray"},{"text":"“Ed? Are you coming? The lanterns are already lit.”","color":"yellow"}]
execute if score #t bz.state matches 150 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“I'm coming. Lead the way… you know the path.”","color":"aqua"}]
execute if score #t bz.state matches 240 run tellraw @a {"text":"That second voice… Edmund never once said his name.","color":"gray","italic":true}
execute if score #t bz.state matches 340 run function nameless:fx/fade
execute if score #t bz.state matches 340 run execute as @a at @s run playsound nameless:world.teleport hostile @s ~ ~ ~ 0.8 1.0
execute if score #t bz.state matches 360.. run function nameless:ch3/finish
