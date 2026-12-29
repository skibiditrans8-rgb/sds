summon minecraft:item_display ~ ~-6.75 ~8 {Tags:["bz.ent","bz.site3"],item:{id:"minecraft:nautilus_shell",Count:1b,tag:{CustomModelData:200}},item_display:"fixed",billboard:"vertical",brightness:{block:15,sky:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,-0.0f,0f,1.0f],scale:[0.6f,0.6f,0.6f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction ~ ~-7.1 ~8 {Tags:["bz.ent","bz.click","bz.site3","bz.i_disk3"],width:1.1f,height:1.2f,response:1b}
summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.site3"]}
scoreboard players set #built3 bz.var 1
