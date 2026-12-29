tellraw @a ["",{"text":"<Eli> ","color":"dark_gray"},{"text":"it is faster now. do not stop.","color":"light_purple"}]
execute as @a at @s rotated ~ 0 positioned ^3 ^ ^-3 run playsound nameless:nameless.breath hostile @s ~ ~ ~ 1 0.6
execute as @a at @s rotated ~ 0 positioned ^-3 ^ ^-2 run playsound nameless:nameless.growl hostile @s ~ ~ ~ 0.6 0.5
