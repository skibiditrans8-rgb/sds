scoreboard players add @s bz.life 1
scoreboard players operation #fbc bz.var = @s bz.fbid
execute as @e[type=minecraft:interaction,tag=bz.fbx] if score @s bz.fbid = #fbc bz.var run tag @s add bz.fbme
execute if entity @s[tag=!bz.fbback] if data entity @e[type=minecraft:interaction,tag=bz.fbme,limit=1] attack run function nameless:boss/fb_reflect
execute if entity @s[tag=bz.fbback] run function nameless:boss/fb_return
execute if entity @s[tag=!bz.fbback] run function nameless:boss/fb_fly
execute if entity @s[tag=!bz.fbdone] at @s run tp @e[type=minecraft:interaction,tag=bz.fbme,limit=1] ~ ~-1.1 ~
tag @e[type=minecraft:interaction,tag=bz.fbme] remove bz.fbme
