execute unless entity @a[predicate=nameless:in_archive] run function nameless:ch9/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..40 run function nameless:ch9/respawn
function nameless:fx/keep_dark
execute if score #t bz.state matches 10 run execute as @a at @s run playsound nameless:music.title record @s ~ ~ ~ 0.7 1.2
execute if score #t bz.state matches 10 run execute in nameless:archive run particle minecraft:end_rod 0.5 66 2.5 4 1.5 2 0.05 200 force
execute if score #t bz.state matches 60 run tellraw @a ["",{"text":"✦ Recovered letter of the name ","color":"aqua"},{"text":"(5/6): ","color":"gray"},{"text":"A","color":"gold","bold":true}]
execute if score #t bz.state matches 60 run execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 160 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“I remember… I remember what he was called. I took the last letter with me, because I feared it most.”","color":"aqua"}]
execute if score #t bz.state matches 300 run tellraw @a ["",{"text":"✦ Recovered letter of the name ","color":"aqua"},{"text":"(6/6): ","color":"gray"},{"text":"H","color":"gold","bold":true}]
execute if score #t bz.state matches 300 run execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 420 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“You have them all. In the order they came back to you.”","color":"aqua"}]
execute if score #t bz.state matches 530 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“I left him beneath the beam, at the Threshold. Take me with you. I must knock.”","color":"aqua"}]
execute if score #t bz.state matches 660 run function nameless:fx/fade
execute if score #t bz.state matches 660 run execute as @a at @s run playsound nameless:world.teleport hostile @s ~ ~ ~ 0.8 1.0
execute if score #t bz.state matches 680.. run function nameless:ch9/finish
