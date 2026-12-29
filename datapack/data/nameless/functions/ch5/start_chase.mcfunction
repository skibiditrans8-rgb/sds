scoreboard players set #step bz.state 4
scoreboard players set #t bz.state 0
scoreboard players set #cp bz.var 4
scoreboard players set #noise bz.var 0
scoreboard players set #ds bz.var 0
function nameless:fx/scares_off
function nameless:haunt/clear
execute as @a at @s run playsound nameless:world.unlock block @s ~ ~ ~ 1.0 1.0
execute as @a at @s run playsound nameless:world.rumble hostile @s ~ ~ ~ 1.0 1.0
execute in nameless:collapse run fill 11 64 48 12 66 50 minecraft:air
execute in nameless:collapse run particle minecraft:large_smoke 12 65 49.5 0.6 1 1 0.02 80 force
scoreboard players set #amb bz.var 7
function nameless:ch5/chase_reset
scoreboard players set #chaseT bz.var 0
title @a times 0 30 10
title @a subtitle {"text":"to the elevator, east","color":"white","italic":true}
title @a title {"text":"RUN","color":"red"}
tellraw @a {"text":"The elevator has started. So has something else. RUN down the tunnel to the east!","color":"red"}
