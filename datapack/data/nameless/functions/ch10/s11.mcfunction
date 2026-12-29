execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 30 run tellraw @a ["",{"text":"<Josiah> ","color":"dark_gray"},{"text":"“Then let him stay where he left me.”","color":"gold"}]
execute if score #t bz.state matches 140 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.josiah] at @s run particle minecraft:end_rod ~ ~1.5 ~ 0.4 1 0.4 0.05 120 force
execute if score #t bz.state matches 140 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.josiah] run function nameless:rig/remove
execute if score #t bz.state matches 140 run execute as @a at @s run playsound nameless:nameless.vanish hostile @s ~ ~ ~ 0.8 1.3
execute if score #t bz.state matches 140 run stopsound @a record
execute if score #t bz.state matches 200 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“No… please. Do not forget me. Remember at least my name!”","color":"aqua"}]
execute if score #t bz.state matches 320 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“My name is… my name is…”","color":"aqua"}]
execute if score #t bz.state matches 330 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.edfig] bz.mode 6
execute if score #t bz.state matches 330 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.edfig] bz.hm 9
execute if score #t bz.state matches 420 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"…who…?","color":"dark_red","italic":true}]
execute if score #t bz.state matches 420 run execute in nameless:threshold run setblock 0 65 0 minecraft:chain
execute if score #t bz.state matches 420 run effect give @a minecraft:darkness 8 0 true
execute if score #t bz.state matches 420 run execute as @a at @s run playsound nameless:nameless.moan hostile @s ~ ~ ~ 1.0 0.7
execute if score #t bz.state matches 470 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.edfig] bz.mode 3
execute if score #t bz.state matches 470 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.edfig] bz.hm 3
execute if score #t bz.state matches 470 run execute as @a at @s run playsound nameless:nameless.growl hostile @s ~ ~ ~ 0.9 1.0
execute if score #t bz.state matches 530 run function nameless:fx/fade
execute if score #t bz.state matches 530 run scoreboard players set #ending bz.var 2
execute if score #t bz.state matches 555.. run function nameless:ch10/finish
