scoreboard players operation #minleft bz.var = #tleft bz.var
scoreboard players operation #minleft bz.var /= #c1200 bz.var
scoreboard players add #minleft bz.var 1
execute as @a run tellraw @s ["",{"text":"<Eli> ","color":"dark_gray"},{"selector":"@s"},{"text":", minutes left: ","color":"light_purple"},{"score":{"name":"#minleft","objective":"bz.var"},"color":"red"}]
execute as @a at @s run playsound minecraft:block.sculk_sensor.clicking master @s ~ ~ ~ 1 0.5
