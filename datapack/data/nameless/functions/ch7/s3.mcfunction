execute unless entity @a[predicate=nameless:in_house] run function nameless:ch7/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch7/respawn
function nameless:fx/keep_dark
execute if score #t bz.state matches 2 run scoreboard players set #amb bz.var 0
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 1 66 3 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 0 66 3 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 9 66 30 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 8 66 30 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 1 66 9 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 2 66 9 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 1 66 21 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 2 66 21 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock -7 66 -6 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock -6 66 -6 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 0 65 5 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 8 65 32 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 0 65 11 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 2 65 17 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 2 65 21 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock -6 65 -6 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock -3 66 -2 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 5 66 25 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock -4 66 7 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock 5 66 12 minecraft:chain
execute if score #t bz.state matches 2 run execute in nameless:house run setblock -4 66 15 minecraft:chain
execute if score #t bz.state matches 2 run execute as @a at @s run playsound nameless:scare.slam hostile @s ~ ~ ~ 0.8 1.0
execute if score #t bz.state matches 2 run effect give @a minecraft:darkness 40 0 true
execute if score #t bz.state matches 2 run execute in nameless:house run fill -1 64 15 -1 65 15 minecraft:air
execute if score #t bz.state matches 2 run execute in nameless:house run setblock -1 64 15 minecraft:iron_door[half=lower,facing=west]
execute if score #t bz.state matches 2 run execute in nameless:house run setblock -1 65 15 minecraft:iron_door[half=upper,facing=west]
execute if score #t bz.state matches 2 run execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute if score #t bz.state matches 9 run execute in nameless:house run playsound nameless:world.unlock block @a -0.5 65 15.5 2.0 0.55
execute if score #t bz.state matches 50 run tellraw @a {"text":"The lights went out. Somebody is coming…","color":"gray","italic":true}
execute if score #t bz.state matches 80 run function nameless:ch7/runner_spawn
execute if score #t bz.state matches 120 run execute in nameless:house run playsound nameless:nameless.breath hostile @a 0.6 65 15.5 2 0.8
execute if score #t bz.state matches 158 run execute in nameless:house run fill -1 64 15 -1 65 15 minecraft:air
execute if score #t bz.state matches 158 run execute in nameless:house run setblock -1 64 15 minecraft:iron_door[half=lower,facing=west]
execute if score #t bz.state matches 158 run execute in nameless:house run setblock -1 65 15 minecraft:iron_door[half=upper,facing=west]
execute if score #t bz.state matches 158 run execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute if score #t bz.state matches 158 run execute in nameless:house run setblock 1 66 15 minecraft:air
execute if score #t bz.state matches 158 run execute in nameless:house run setblock 0 66 15 minecraft:chain
execute if score #t bz.state matches 158 run execute as @a at @s run playsound nameless:scare.slam hostile @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 158 run kill @e[type=armor_stand,tag=bz.hrunner]
execute if score #t bz.state matches 185 run execute in nameless:house run playsound nameless:nameless.knock_wood hostile @a -0.5 65.5 15.5 2.4 1.0
execute if score #t bz.state matches 203 run execute in nameless:house run playsound nameless:nameless.knock_wood hostile @a -0.5 65.5 15.5 2.8 0.95
execute if score #t bz.state matches 221 run execute in nameless:house run playsound nameless:nameless.knock_wood hostile @a -0.5 65.5 15.5 3.2 0.9
execute if score #t bz.state matches 250 run function nameless:fx/freeze
execute if score #t bz.state matches 250 run title @a times 0 125 12
execute if score #t bz.state matches 250 run title @a subtitle {"text":""}
execute if score #t bz.state matches 250 run title @a title {"text":"\uE00C","font":"nameless:scare"}
execute if score #t bz.state matches 250 run nameless fx @a hidechat 137
execute if score #t bz.state matches 262 run execute in nameless:house run fill -1 64 15 -1 65 15 minecraft:air
execute if score #t bz.state matches 262 run execute in nameless:house run setblock -1 64 15 minecraft:iron_door[half=lower,facing=west,open=true]
execute if score #t bz.state matches 262 run execute in nameless:house run setblock -1 65 15 minecraft:iron_door[half=upper,facing=west,open=true]
execute if score #t bz.state matches 262 run execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute if score #t bz.state matches 262 run execute in nameless:house run playsound nameless:world.door_creak block @a -0.5 65.5 15.5 2.5 0.8
execute if score #t bz.state matches 300 run execute in nameless:house run playsound nameless:monster.step hostile @a -1.2 64 15.5 1.6 0.85
execute if score #t bz.state matches 322 run execute in nameless:house run playsound nameless:monster.step hostile @a -1.9 64 15.5 1.8 0.85
execute if score #t bz.state matches 344 run execute in nameless:house run playsound nameless:monster.step hostile @a -2.6 64 15.5 2.0 0.85
execute if score #t bz.state matches 352 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.breath hostile @s ^ ^1.6 ^-0.5 1.6 0.8
execute if score #t bz.state matches 366 run execute in nameless:house run playsound nameless:monster.step hostile @a -3.1 64 15.5 2.2 0.85
execute if score #t bz.state matches 380 run title @a clear
execute if score #t bz.state matches 380 run function nameless:ch7/appear
