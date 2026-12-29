scoreboard players set #aCog bz.var 1
kill @e[tag=bz.i_cog]
execute as @a at @s run playsound minecraft:block.grindstone.use block @s ~ ~ ~ 1 0.6
execute as @a at @s run playsound minecraft:block.piston.extend block @s ~ ~ ~ 1.2 0.5
execute in nameless:archive run fill 53 64 41 53 65 41 minecraft:air
execute in nameless:archive run particle minecraft:cloud 53.5 64.8 41.5 0.3 0.5 0.3 0.02 25 force
tellraw @a {"text":"The cog turns. Somewhere in the east wall, stone grinds against stone.","color":"gray","italic":true}
