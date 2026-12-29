execute in nameless:house run fill -1 64 7 -1 65 7 minecraft:air
execute in nameless:house run setblock -1 64 7 minecraft:iron_door[half=lower,facing=west]
execute in nameless:house run setblock -1 65 7 minecraft:iron_door[half=upper,facing=west]
execute in nameless:house run kill @e[type=item,x=-12,y=60,z=-12,dx=26,dy=10,dz=48]
execute in nameless:house run setblock 1 66 3 minecraft:air
execute in nameless:house run setblock 0 66 3 minecraft:lantern[hanging=true]
execute in nameless:house run setblock 9 66 30 minecraft:air
execute in nameless:house run setblock 8 66 30 minecraft:lantern[hanging=true]
execute in nameless:house run setblock 1 66 15 minecraft:air
execute in nameless:house run setblock 0 66 15 minecraft:lantern[hanging=true]
execute in nameless:house run setblock 1 66 21 minecraft:air
execute in nameless:house run setblock 2 66 21 minecraft:lantern[hanging=true]
execute in nameless:house run setblock -7 66 -6 minecraft:air
execute in nameless:house run setblock -6 66 -6 minecraft:lantern[hanging=true]
execute in nameless:house run summon minecraft:text_display 0.04 65.7 8.5 {Tags:["bz.ent","bz.lv_house","bz.writing"],text:'{"text":"I DON\'T REMEMBER","color":"dark_red","bold":true}',billboard:"fixed",background:0,brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.9f,0.9f,0.9f],right_rotation:[0f,0f,0f,1f]},Rotation:[-90f,0f]}
execute in nameless:house run summon minecraft:text_display 2.96 65.6 15.5 {Tags:["bz.ent","bz.lv_house","bz.writing"],text:'{"text":"WHO HELD THE BEAM?","color":"dark_red","bold":true}',billboard:"fixed",background:0,brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0f,1f]},Rotation:[90f,0f]}
execute in nameless:house run summon minecraft:text_display 0.04 65.2 19.5 {Tags:["bz.ent","bz.lv_house","bz.writing"],text:'{"text":"COME BACK COME BACK COME BACK","color":"dark_red","bold":true}',billboard:"fixed",background:0,brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.6f,0.6f,0.6f],right_rotation:[0f,0f,0f,1f]},Rotation:[-90f,0f]}
execute in nameless:house run summon minecraft:text_display -7.96 65.2 -7.5 {Tags:["bz.ent","bz.lv_house","bz.writing"],text:'{"text":"COME BACK COME BACK COME BACK","color":"dark_red","bold":true}',billboard:"fixed",background:0,brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.6f,0.6f,0.6f],right_rotation:[0f,0f,0f,1f]},Rotation:[-90f,0f]}
execute in nameless:house run summon minecraft:armor_stand 1.5 64 22.5 {Tags:["bz.ent","bz.fig","bz.stander","bz.lv_house","bz.rb","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:91}}],Rotation:[180f,0f]}
execute in nameless:house run summon minecraft:armor_stand 1.5 64 22.5 {Tags:["bz.ent","bz.fig","bz.stander","bz.lv_house","bz.rh","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:54}}],Rotation:[180f,0f]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 16
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 4
function nameless:rig/pair
scoreboard players set #bs bz.var 0
scoreboard players set #gone bz.var 0
effect give @a minecraft:darkness 6 0 true
execute as @a at @s run playsound nameless:nameless.moan hostile @s ~ ~ ~ 0.6 0.9
