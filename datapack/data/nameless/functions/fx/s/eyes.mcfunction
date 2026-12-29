kill @e[type=item_display,tag=bz.eyesfar]
execute as @a[limit=1] at @s anchored eyes positioned ^ ^ ^14 run summon minecraft:item_display ~ ~ ~ {Tags:["bz.ent","bz.eyesfar"],item:{id:"minecraft:command_block_minecart",Count:1b,tag:{CustomModelData:89}},item_display:"none",billboard:"fixed",brightness:{block:15,sky:15},transformation:{translation:[0.0f,0.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[0.7f,0.7f,0.7f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute as @a[limit=1] at @s run playsound nameless:world.heartbeat hostile @s ~ ~ ~ 0.6 1
