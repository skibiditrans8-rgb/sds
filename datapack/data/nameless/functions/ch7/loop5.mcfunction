kill @e[type=text_display,tag=bz.writing]
execute in nameless:house run setblock 1 66 3 minecraft:air
execute in nameless:house run setblock 0 66 3 minecraft:chain
execute in nameless:house run setblock 9 66 30 minecraft:air
execute in nameless:house run setblock 8 66 30 minecraft:chain
execute in nameless:house run setblock 1 66 9 minecraft:air
execute in nameless:house run setblock 2 66 9 minecraft:chain
execute in nameless:house run setblock 1 66 15 minecraft:air
execute in nameless:house run setblock 0 66 15 minecraft:chain
execute in nameless:house run setblock 1 66 21 minecraft:air
execute in nameless:house run setblock 2 66 21 minecraft:chain
execute in nameless:house run setblock -7 66 -6 minecraft:air
execute in nameless:house run setblock -6 66 -6 minecraft:chain
execute in nameless:house run setblock 0 65 5 minecraft:redstone_wall_torch[facing=east]
execute in nameless:house run setblock 8 65 32 minecraft:redstone_wall_torch[facing=east]
execute in nameless:house run setblock 0 65 11 minecraft:redstone_wall_torch[facing=east]
execute in nameless:house run setblock 2 65 17 minecraft:redstone_wall_torch[facing=west]
execute in nameless:house run setblock 2 65 21 minecraft:redstone_wall_torch[facing=west]
execute in nameless:house run setblock -6 65 -6 minecraft:redstone_wall_torch[facing=west]
execute in nameless:house run fill 3 64 12 3 65 12 minecraft:air
execute in nameless:house run setblock 3 64 12 minecraft:dark_oak_door[half=lower,facing=east]
execute in nameless:house run setblock 3 65 12 minecraft:dark_oak_door[half=upper,facing=east]
execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute as @a at @s run playsound nameless:world.door_creak block @s ~ ~ ~ 1.0 0.8
effect give @a minecraft:darkness 6 0 true
tellraw @a {"text":"Red light. My heart is pounding. The second door has opened.","color":"gray","italic":true}
tellraw @a {"text":"Goal: check the second room.","color":"yellow"}
