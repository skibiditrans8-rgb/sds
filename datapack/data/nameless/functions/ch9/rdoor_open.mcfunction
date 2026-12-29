scoreboard players set #aDoor bz.var 1
execute in nameless:archive run fill -50 64 89 -50 66 89 minecraft:air
kill @e[tag=bz.i_rdoor]
execute as @a at @s run playsound minecraft:block.iron_door.open block @s ~ ~ ~ 1 0.6
tellraw @a {"text":"The key turns. The bars swing open, and something inside the room rustles.","color":"gray","italic":true}
