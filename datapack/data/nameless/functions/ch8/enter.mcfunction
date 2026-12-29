scoreboard players set #step bz.state 4
scoreboard players set #t bz.state 0
function nameless:fx/fade
execute as @a at @s run playsound nameless:world.teleport hostile @s ~ ~ ~ 0.8 1.0
kill @e[type=armor_stand,tag=bz.fig,tag=!bz.keep]
