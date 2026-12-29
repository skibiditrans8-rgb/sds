execute at @s facing entity @e[type=minecraft:armor_stand,tag=bz.rb,tag=bz.boss,limit=1] eyes run tp @s ^ ^ ^0.9 ~ ~
execute at @s run particle minecraft:soul_fire_flame ~ ~ ~ 0.15 0.15 0.15 0.02 6 force
execute at @s positioned ~ ~-1.8 ~ if entity @e[type=minecraft:armor_stand,tag=bz.rb,tag=bz.boss,distance=..1.6] run function nameless:boss/fb_boom
execute if entity @s[tag=!bz.fbdone] if score @s bz.life matches 60.. run function nameless:boss/fb_pop
