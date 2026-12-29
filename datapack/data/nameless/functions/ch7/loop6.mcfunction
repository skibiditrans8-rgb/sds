execute in nameless:house run setblock 0 65 5 minecraft:air
execute in nameless:house run setblock 8 65 32 minecraft:air
execute in nameless:house run setblock 0 65 11 minecraft:air
execute in nameless:house run setblock 2 65 17 minecraft:air
execute in nameless:house run setblock 2 65 21 minecraft:air
execute in nameless:house run setblock -6 65 -6 minecraft:air
execute in nameless:house run setblock 1 66 3 minecraft:air
execute in nameless:house run setblock 0 66 3 minecraft:lantern[hanging=true]
execute in nameless:house run setblock 9 66 30 minecraft:air
execute in nameless:house run setblock 8 66 30 minecraft:lantern[hanging=true]
execute in nameless:house run setblock 1 66 9 minecraft:air
execute in nameless:house run setblock 2 66 9 minecraft:lantern[hanging=true]
execute in nameless:house run setblock 1 66 15 minecraft:air
execute in nameless:house run setblock 0 66 15 minecraft:lantern[hanging=true]
execute in nameless:house run setblock 1 66 21 minecraft:air
execute in nameless:house run setblock 2 66 21 minecraft:lantern[hanging=true]
execute in nameless:house run setblock -7 66 -6 minecraft:air
execute in nameless:house run setblock -6 66 -6 minecraft:lantern[hanging=true]
execute in nameless:house run fill -1 64 7 -1 65 7 minecraft:air
execute in nameless:house run setblock -1 64 7 minecraft:dark_oak_door[half=lower,facing=west]
execute in nameless:house run setblock -1 65 7 minecraft:dark_oak_door[half=upper,facing=west]
execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute in nameless:house run fill 3 64 12 3 65 12 minecraft:air
execute in nameless:house run setblock 3 64 12 minecraft:dark_oak_door[half=lower,facing=east]
execute in nameless:house run setblock 3 65 12 minecraft:dark_oak_door[half=upper,facing=east]
execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute in nameless:house run fill -1 64 15 -1 65 15 minecraft:air
execute in nameless:house run setblock -1 64 15 minecraft:dark_oak_door[half=lower,facing=west]
execute in nameless:house run setblock -1 65 15 minecraft:dark_oak_door[half=upper,facing=west]
execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute as @a at @s run playsound nameless:world.unlock block @s ~ ~ ~ 1.0 1.0
execute in nameless:house run setblock 0 65 14 minecraft:air
execute in nameless:house run setblock 0 65 14 minecraft:dark_oak_wall_sign[facing=east]{front_text:{messages:['{"text":""}','{"text":""}','{"text":""}','{"text":""}']}}
tellraw @a {"text":"The ticking has stopped. The key fits the third door.","color":"gray","italic":true}
tellraw @a {"text":"Goal: enter the third room.","color":"yellow"}
