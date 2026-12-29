scoreboard players set #mod bz.var 3
function nameless:util/rng
execute if score #rng bz.var matches 0 run execute as @a at @s run playsound nameless:jumpscare.scream1 hostile @s ~ ~ ~ 1.0 1.0
execute if score #rng bz.var matches 1 run execute as @a at @s run playsound nameless:jumpscare.scream2 hostile @s ~ ~ ~ 1.0 1.0
execute if score #rng bz.var matches 2 run execute as @a at @s run playsound nameless:jumpscare.scream3 hostile @s ~ ~ ~ 1.0 1.0
execute if score #rng bz.var matches 0 run execute as @a at @s run playsound nameless:jumpscare.scream2 hostile @s ~ ~ ~ 0.55 0.72
execute if score #rng bz.var matches 1 run execute as @a at @s run playsound nameless:jumpscare.scream3 hostile @s ~ ~ ~ 0.55 0.72
execute if score #rng bz.var matches 2 run execute as @a at @s run playsound nameless:jumpscare.scream1 hostile @s ~ ~ ~ 0.55 0.72
execute as @a at @s run playsound nameless:jumpscare.sting hostile @s ~ ~ ~ 0.9 1.0
execute as @a at @s run playsound nameless:jumpscare.hit hostile @s ~ ~ ~ 1.0 1.0
execute as @a at @s run playsound nameless:jumpscare.shriek hostile @s ~ ~ ~ 0.4 1.15
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom hostile @s ~ ~ ~ 0.5 0.55
execute as @a at @s run playsound minecraft:entity.enderman.scream hostile @s ~ ~ ~ 0.45 0.5
