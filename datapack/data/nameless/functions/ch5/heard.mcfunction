scoreboard players set #noise bz.var 0
scoreboard players set #heard bz.var 1
scoreboard players set #heardT bz.var 0
scoreboard players set #ds bz.var 0
function nameless:ch5/lone_monster
function nameless:fx/freeze
effect give @a minecraft:darkness 10 0 true
execute as @a at @s run playsound nameless:world.heartbeat hostile @s ~ ~ ~ 1.0 1.0
