execute in nameless:house run fill -1 64 7 -1 65 7 minecraft:air
execute in nameless:house run setblock -1 64 7 minecraft:dark_oak_door[half=lower,facing=west]
execute in nameless:house run setblock -1 65 7 minecraft:dark_oak_door[half=upper,facing=west]
execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute in nameless:house run setblock 1 66 3 minecraft:air
execute in nameless:house run setblock 0 66 3 minecraft:chain
execute in nameless:house run setblock 9 66 30 minecraft:air
execute in nameless:house run setblock 8 66 30 minecraft:chain
execute in nameless:house run setblock 1 66 15 minecraft:air
execute in nameless:house run setblock 0 66 15 minecraft:chain
execute in nameless:house run setblock 1 66 21 minecraft:air
execute in nameless:house run setblock 2 66 21 minecraft:chain
execute in nameless:house run setblock -7 66 -6 minecraft:air
execute in nameless:house run setblock -6 66 -6 minecraft:chain
execute as @a at @s run playsound nameless:world.door_creak block @s ~ ~ ~ 1.0 1.0
tellraw @a {"text":"The lamps went out. One door has opened a crack. Behind it I can hear a music-box spring.","color":"gray","italic":true}
tellraw @a {"text":"Goal: look into the open room (open the door with right-click).","color":"yellow"}
