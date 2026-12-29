scoreboard players set #aRug bz.var 1
kill @e[tag=bz.i_rug]
execute in nameless:archive run fill -38 64 120 -36 64 122 minecraft:air
execute in nameless:archive run setblock -37 63 121 minecraft:ladder[facing=south]
execute as @a at @s run playsound minecraft:block.wool.break player @s ~ ~ ~ 1 0.7
tellraw @a {"text":"The rug was hiding a hatch. A ladder leads down into the dark.","color":"gray","italic":true}
