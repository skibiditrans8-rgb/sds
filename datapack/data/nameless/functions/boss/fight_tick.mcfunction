execute if score #bHP bz.var matches 1.. run function nameless:boss/music
execute if score #bSince bz.var matches ..11 run scoreboard players add #bSince bz.var 1
execute as @e[type=interaction,tag=bz.bhit] if data entity @s attack at @s run function nameless:boss/hit
execute if score #js bz.var matches 0 as @e[type=item_display,tag=bz.fb] at @s run function nameless:boss/fb_step
execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.boss] run function nameless:boss/reset_do
