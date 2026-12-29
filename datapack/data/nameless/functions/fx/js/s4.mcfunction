execute at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~ ~
execute if score #jsT bz.var matches 1 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 1 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:14,start_interpolation:0,transformation:{translation:[0.000f,0.140f,3.000f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.900f,0.900f,0.900f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 1 run execute as @a at @s run playsound nameless:world.heartbeat hostile @s ~ ~ ~ 0.9 1.0
execute if score #jsT bz.var matches 16 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 16 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:24,start_interpolation:0,transformation:{translation:[0.000f,0.140f,2.200f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.900f,0.900f,0.900f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 18 run execute as @a at @s run playsound nameless:jumpscare.riser hostile @s ~ ~ ~ 0.9 1.0
execute if score #jsT bz.var matches 24 run execute as @a at @s run playsound nameless:nameless.whisper hostile @s ~ ~ ~ 0.7 0.8
execute if score #jsT bz.var matches 42 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 42 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:2,start_interpolation:0,transformation:{translation:[0.000f,0.140f,2.200f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.900f,0.040f,0.900f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 45 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 45 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:2,start_interpolation:0,transformation:{translation:[0.000f,0.140f,2.200f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.900f,0.900f,0.900f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 50 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 50 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:3,start_interpolation:0,transformation:{translation:[0.000f,0.210f,1.200f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[1.600f,1.600f,1.600f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 52 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {item:{id:"minecraft:command_block_minecart",Count:1b,tag:{CustomModelData:87}}}
execute if score #jsT bz.var matches 52 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 52 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[0.000f,0.085f,0.700f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.850f,0.850f,0.850f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 52 run function nameless:fx/js/scream
execute if score #jsT bz.var matches 53 run execute as @a[limit=1] run function nameless:fx/js/dmg
execute if score #jsT bz.var matches 53 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.60 ~-0.90
execute if score #jsT bz.var matches 54 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.40 ~1.10
execute if score #jsT bz.var matches 55 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.10 ~0.80
execute if score #jsT bz.var matches 56 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.80 ~-0.70
execute if score #jsT bz.var matches 57 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.90 ~-1.20
execute if score #jsT bz.var matches 58 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.00 ~1.40
execute if score #jsT bz.var matches 59 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.50 ~0.40
execute if score #jsT bz.var matches 60 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.80 ~-1.00
execute if score #jsT bz.var matches 61 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.60 ~-0.90
execute if score #jsT bz.var matches 62 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.40 ~1.10
execute if score #jsT bz.var matches 63 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.10 ~0.80
execute if score #jsT bz.var matches 64 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.80 ~-0.70
execute if score #jsT bz.var matches 65 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.90 ~-1.20
execute if score #jsT bz.var matches 66 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.00 ~1.40
execute if score #jsT bz.var matches 67 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.50 ~0.40
execute if score #jsT bz.var matches 68 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.80 ~-1.00
execute if score #jsT bz.var matches 69 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.60 ~-0.90
execute if score #jsT bz.var matches 70 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.40 ~1.10
execute if score #jsT bz.var matches 71 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.10 ~0.80
execute if score #jsT bz.var matches 72 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.80 ~-0.70
execute if score #jsT bz.var matches 56 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 56 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[0.000f,0.085f,0.620f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.850f,0.850f,0.850f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 74 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.56 ~-0.32
execute if score #jsT bz.var matches 76 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.49 ~0.39
execute if score #jsT bz.var matches 78 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.39 ~0.28
execute if score #jsT bz.var matches 80 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.63 ~-0.24
execute if score #jsT bz.var matches 82 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.32 ~-0.42
execute if score #jsT bz.var matches 84 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.35 ~0.49
execute if score #jsT bz.var matches 80 run title @a times 0 30 14
execute if score #jsT bz.var matches 80 run title @a subtitle {"text":""}
execute if score #jsT bz.var matches 80 run title @a title {"text":"\uE00C","font":"nameless:scare"}
execute if score #jsT bz.var matches 80 run nameless fx @a hidechat 44
execute if score #jsT bz.var matches 86 run kill @e[type=item_display,tag=bz.jsd,limit=1]
execute if score #jsT bz.var matches 100.. run function nameless:fx/js_end
