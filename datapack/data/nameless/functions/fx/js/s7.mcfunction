execute if score #jsT bz.var matches 1 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 1 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:20,start_interpolation:0,transformation:{translation:[0.000f,0.120f,3.200f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.700f,0.700f,0.700f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 1 run execute as @a at @s run playsound nameless:world.heartbeat hostile @s ~ ~ ~ 0.5 1.0
execute if score #jsT bz.var matches 22 run execute as @a at @s run playsound nameless:nameless.whisper hostile @s ~ ~ ~ 0.4 0.9
execute if score #jsT bz.var matches 36 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 36 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:24,start_interpolation:0,transformation:{translation:[0.000f,0.120f,2.400f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.700f,0.700f,0.700f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 62 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 62 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:10,start_interpolation:0,transformation:{translation:[0.000f,0.120f,2.400f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.010f,0.010f,0.010f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 64 run execute as @a[limit=1] run function nameless:fx/js/dmg
execute if score #jsT bz.var matches 72 run kill @e[type=item_display,tag=bz.jsd,limit=1]
execute if score #jsT bz.var matches 80.. run function nameless:fx/js_end
