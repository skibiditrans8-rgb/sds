scoreboard players set #step bz.state 3
scoreboard players set #t bz.state 0
kill @e[tag=bz.scarf]
scoreboard players set #cp bz.var 1
scoreboard players set #dk bz.var 0
kill @e[type=armor_stand,tag=bz.stander]
execute in nameless:house run tp @a[x=-12,y=60,z=-12,dx=26,dy=12,dz=48] -2.5 64 15.5 90 0
execute in nameless:house run fill -1 64 15 -1 65 15 minecraft:air
execute in nameless:house run setblock -1 64 15 minecraft:iron_door[half=lower,facing=west]
execute in nameless:house run setblock -1 65 15 minecraft:iron_door[half=upper,facing=west]
execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute in nameless:house run playsound nameless:world.unlock block @a -0.5 65 15.5 2.0 0.65
execute in nameless:house run playsound minecraft:block.iron_door.close block @a -0.5 65 15.5 1.6 0.8
tellraw @a {"text":"Someone embroidered a letter on the scarf. The fourth.","color":"gray","italic":true}
tellraw @a {"text":"Behind me a key turned in the lock. By itself.","color":"gray","italic":true}
tellraw @a ["",{"text":"✦ Recovered letter of the name ","color":"aqua"},{"text":"(4/6): ","color":"gray"},{"text":"I","color":"gold","bold":true}]
execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 1.0
