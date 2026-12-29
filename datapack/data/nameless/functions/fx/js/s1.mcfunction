execute at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~ ~
execute if score #jsT bz.var matches 1 run stopsound @a
execute if score #jsT bz.var matches 7 run title @a times 0 2 1
execute if score #jsT bz.var matches 7 run title @a subtitle {"text":""}
execute if score #jsT bz.var matches 7 run title @a title {"text":"\uE007","font":"nameless:scare"}
execute if score #jsT bz.var matches 6 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 6 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:0,start_interpolation:0,transformation:{translation:[0.000f,0.090f,0.720f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.900f,0.900f,0.900f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 6 run function nameless:fx/js/scream
execute if score #jsT bz.var matches 8 run execute as @a[limit=1] run function nameless:fx/js/dmg
execute if score #jsT bz.var matches 8 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.60 ~-0.90
execute if score #jsT bz.var matches 9 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.40 ~1.10
execute if score #jsT bz.var matches 10 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.10 ~0.80
execute if score #jsT bz.var matches 11 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.80 ~-0.70
execute if score #jsT bz.var matches 12 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.90 ~-1.20
execute if score #jsT bz.var matches 13 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.00 ~1.40
execute if score #jsT bz.var matches 14 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.50 ~0.40
execute if score #jsT bz.var matches 15 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.80 ~-1.00
execute if score #jsT bz.var matches 16 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.60 ~-0.90
execute if score #jsT bz.var matches 17 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.40 ~1.10
execute if score #jsT bz.var matches 18 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.10 ~0.80
execute if score #jsT bz.var matches 19 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.80 ~-0.70
execute if score #jsT bz.var matches 20 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.90 ~-1.20
execute if score #jsT bz.var matches 21 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.00 ~1.40
execute if score #jsT bz.var matches 22 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.50 ~0.40
execute if score #jsT bz.var matches 23 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.80 ~-1.00
execute if score #jsT bz.var matches 24 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.60 ~-0.90
execute if score #jsT bz.var matches 25 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-1.40 ~1.10
execute if score #jsT bz.var matches 26 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~1.10 ~0.80
execute if score #jsT bz.var matches 12 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 12 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[0.030f,0.110f,0.650f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.950f,0.950f,0.950f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 14 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 14 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[-0.030f,0.080f,0.590f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.950f,0.950f,0.950f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 16 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 16 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[0.030f,0.110f,0.650f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.950f,0.950f,0.950f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 18 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 18 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[-0.030f,0.080f,0.590f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.950f,0.950f,0.950f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 20 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 20 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[0.030f,0.110f,0.650f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.950f,0.950f,0.950f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 22 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 22 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[-0.030f,0.080f,0.590f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.950f,0.950f,0.950f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 24 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 24 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[0.030f,0.110f,0.650f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.950f,0.950f,0.950f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 26 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {start_interpolation:-1}
execute if score #jsT bz.var matches 26 run data merge entity @e[type=item_display,tag=bz.jsd,limit=1] {interpolation_duration:1,start_interpolation:0,transformation:{translation:[-0.030f,0.080f,0.590f],left_rotation:[-0.00000f,1.00000f,0.0f,0.0f],scale:[0.950f,0.950f,0.950f],right_rotation:[0.0f,0.0f,0.0f,1.0f]}}
execute if score #jsT bz.var matches 28 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.56 ~-0.32
execute if score #jsT bz.var matches 30 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.49 ~0.39
execute if score #jsT bz.var matches 32 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.39 ~0.28
execute if score #jsT bz.var matches 34 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.63 ~-0.24
execute if score #jsT bz.var matches 36 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.32 ~-0.42
execute if score #jsT bz.var matches 38 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.35 ~0.49
execute if score #jsT bz.var matches 40 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.52 ~0.14
execute if score #jsT bz.var matches 42 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~-0.28 ~-0.35
execute if score #jsT bz.var matches 44 at @e[type=marker,tag=bz.jslock,distance=..8,limit=1] run tp @s ~ ~ ~ ~0.56 ~-0.32
execute if score #jsT bz.var matches 16 run execute as @a at @s run playsound nameless:jumpscare.ring hostile @s ~ ~ ~ 0.45 1.0
execute if score #jsT bz.var matches 36 run execute as @a at @s run playsound nameless:world.heartbeat hostile @s ~ ~ ~ 0.9 1.0
execute if score #jsT bz.var matches 42 run title @a times 0 30 14
execute if score #jsT bz.var matches 42 run title @a subtitle {"text":""}
execute if score #jsT bz.var matches 42 run title @a title {"text":"\uE00C","font":"nameless:scare"}
execute if score #jsT bz.var matches 42 run nameless fx @a hidechat 44
execute if score #jsT bz.var matches 48 run kill @e[type=item_display,tag=bz.jsd,limit=1]
execute if score #jsT bz.var matches 67.. run function nameless:fx/js_end
