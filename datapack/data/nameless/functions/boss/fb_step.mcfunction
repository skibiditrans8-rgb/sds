scoreboard players add @s bz.life 1
execute positioned ~ ~-1.1 ~ if entity @a[distance=..1.1] at @s run function nameless:boss/fb_hit
execute if entity @s[tag=!bz.fbdone] unless block ~ ~ ~ #nameless:passable run function nameless:boss/fb_pop
execute if entity @s[tag=!bz.fbdone] if score @s bz.life matches 100.. run kill @s
execute if entity @s[tag=!bz.fbdone,tag=bz.fb1] run tp @s ^ ^ ^0.5
execute if entity @s[tag=!bz.fbdone,tag=bz.fb2] run tp @s ^ ^ ^0.62
execute if entity @s[tag=!bz.fbdone,tag=bz.fb3] run tp @s ^ ^ ^0.75
execute if entity @s[tag=!bz.fbdone] run particle minecraft:flame ~ ~ ~ 0.12 0.12 0.12 0.02 3 force
execute if entity @s[tag=!bz.fbdone] run particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.01 2 force
