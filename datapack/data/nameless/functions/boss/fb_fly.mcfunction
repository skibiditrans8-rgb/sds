execute positioned ~ ~-1.1 ~ if entity @a[distance=..1.1] at @s run function nameless:boss/fb_hit
execute if entity @s[tag=!bz.fbdone] unless block ~ ~ ~ #nameless:passable run function nameless:boss/fb_pop
execute if entity @s[tag=!bz.fbdone] if score @s bz.life matches 100.. run function nameless:boss/fb_pop
execute if entity @s[tag=!bz.fbdone,tag=bz.fb1] at @s run tp @s ^ ^ ^0.45
execute if entity @s[tag=!bz.fbdone,tag=bz.fb2] at @s run tp @s ^ ^ ^0.55
execute if entity @s[tag=!bz.fbdone,tag=bz.fb3] at @s run tp @s ^ ^ ^0.65
execute if entity @s[tag=!bz.fbdone] at @s run particle minecraft:flame ~ ~ ~ 0.12 0.12 0.12 0.02 3 force
execute if entity @s[tag=!bz.fbdone] at @s run particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.01 2 force
