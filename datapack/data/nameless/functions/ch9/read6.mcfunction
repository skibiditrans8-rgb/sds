scoreboard players set #apg6 bz.var 1
scoreboard players add #pages bz.var 1
kill @e[tag=bz.apage6]
execute as @a at @s run playsound nameless:world.page player @s ~ ~ ~ 1.0 1.0
function nameless:ch9/page_hud
execute if score #pages bz.var matches 1 run function nameless:ch9/confess1
execute if score #pages bz.var matches 2 run function nameless:ch9/confess2
execute if score #pages bz.var matches 3 run function nameless:ch9/confess3
execute if score #pages bz.var matches 4 run function nameless:ch9/confess4
execute if score #pages bz.var matches 5 run function nameless:ch9/confess5
execute if score #pages bz.var matches 6 run function nameless:ch9/confess6
execute if score #pages bz.var matches 2 run function nameless:ch9/dim2
execute if score #pages bz.var matches 3 run function nameless:ch9/dim3
execute if score #pages bz.var matches 4 run function nameless:ch9/dim4
execute if score #pages bz.var matches 5 run function nameless:ch9/dim5
execute if score #pages bz.var matches 6 run function nameless:ch9/dim6
