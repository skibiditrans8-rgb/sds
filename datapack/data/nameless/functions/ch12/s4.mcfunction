execute if score #t bz.state matches 10 run nameless fx @a glitch 30
execute if score #t bz.state matches 10 run execute as @a at @s run playsound minecraft:block.end_portal.spawn master @s ~ ~ ~ 0.7 1.4
execute if score #t bz.state matches 45 run nameless fx @a glitch 60
execute if score #t bz.state matches 45 run tellraw @a {"text":"The screen... it is pulling me in.","color":"gray","italic":true}
execute if score #t bz.state matches 80 run nameless fx @a error 30
execute if score #t bz.state matches 80 run execute as @a at @s run playsound minecraft:entity.enderman.teleport master @s ~ ~ ~ 1 0.4
execute if score #t bz.state matches 100 run function nameless:ch13/start
