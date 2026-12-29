kill @e[type=armor_stand,tag=bz.facefig]
function nameless:fx/unfreeze
function nameless:fx/fade
execute as @a at @s run playsound nameless:world.teleport hostile @s ~ ~ ~ 0.8 1.0
scoreboard players set #step bz.state 5
scoreboard players set #t bz.state 0
