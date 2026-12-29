scoreboard players set #zoneH bz.var 1
tellraw @a ["",{"text":"<???> ","color":"dark_gray"},{"text":"“The ceiling is cracking. Ed, get back!”","color":"yellow"}]
execute as @a at @s run playsound nameless:world.rumble ambient @s ~ ~ ~ 0.6 0.8
