stopsound @a record
execute in nameless:house run playsound nameless:music.box_full record @a -3.5 65.5 7.5 2.5 1
execute in nameless:house run particle minecraft:note -3.5 66 7.5 0.3 0.2 0.3 1 12 force
execute if score #box bz.var matches 0 run function nameless:ch7/first_wind
