execute if score #light bz.var matches ..450 run function nameless:ch10/banish
scoreboard players set #light bz.var 1500
function nameless:ch10/lamp_on
execute as @a at @s run playsound nameless:world.lantern block @s ~ ~ ~ 1.0 1.0
scoreboard players set #mt bz.var 9
particle minecraft:flame 0.5 65.6 0.5 0.2 0.3 0.2 0.02 25 force
