scoreboard players set #step bz.state 3
scoreboard players set #t bz.state 0
execute in nameless:mistwood run fill -1 64 166 1 66 166 minecraft:air
execute as @a at @s run playsound nameless:world.unlock block @s ~ ~ ~ 1.0 1.0
execute as @a at @s run playsound nameless:world.rumble hostile @s ~ ~ ~ 0.7 1.0
tellraw @a {"text":"Something ground open in the north. The gate by the descent has opened.","color":"gray","italic":true}
tellraw @a {"text":"Goal: go north to the descent underground. Do not lose sight of the figure!","color":"yellow"}
