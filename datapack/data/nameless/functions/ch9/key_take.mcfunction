scoreboard players set #aKey bz.var 1
kill @e[tag=bz.keyp]
kill @e[tag=bz.i_key]
execute as @a at @s run playsound minecraft:block.chain.place player @s ~ ~ ~ 1 1.3
tellraw @a {"text":"✎ An old iron key. The tag on it reads: “Reading room”.","color":"gold"}
