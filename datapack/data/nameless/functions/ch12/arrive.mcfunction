nameless fx @a corrupt
nameless fx @a blackout 232
function nameless:fx/freeze
effect give @a minecraft:resistance 14 4 true
time set 13000
weather rain 2400
execute as @a at @s run playsound minecraft:ambient.cave ambient @s ~ ~ ~ 1 0.5
execute as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 1 0.7
execute as @a at @s run playsound nameless:glitch.burst master @s ~ ~ ~ 1 0.6
execute as @a[limit=1] at @s run function nameless:ch12/place
