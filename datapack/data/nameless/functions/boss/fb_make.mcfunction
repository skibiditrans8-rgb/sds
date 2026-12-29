summon minecraft:item_display ~ ~ ~ {Tags:["bz.ent","bz.fb","bz.fbnew"],item:{id:"minecraft:fire_charge",Count:1b},item_display:"none",billboard:"center",brightness:{block:15,sky:15},interpolation_duration:0,start_interpolation:0,transformation:{translation:[0.0f,0.0f,0.0f],left_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.2f,2.2f,2.2f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
tp @e[type=item_display,tag=bz.fbnew,limit=1] ~ ~ ~ ~ ~
execute if score #bPh bz.var matches 1 run tag @e[type=item_display,tag=bz.fbnew] add bz.fb1
execute if score #bPh bz.var matches 2 run tag @e[type=item_display,tag=bz.fbnew] add bz.fb2
execute if score #bPh bz.var matches 3 run tag @e[type=item_display,tag=bz.fbnew] add bz.fb3
tag @e[type=item_display,tag=bz.fbnew] remove bz.fbnew
