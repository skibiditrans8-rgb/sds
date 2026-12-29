scoreboard players set #ev bz.var 0
fill ~-4 ~-8 ~-1 ~4 ~-5 ~9 minecraft:air replace minecraft:soul_lantern
fill ~-4 ~-8 ~-1 ~4 ~-5 ~9 minecraft:candle[lit=false,candles=3] replace minecraft:candle
execute as @a at @s run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 1 0.6
execute as @a at @s run playsound minecraft:block.conduit.deactivate master @s ~ ~ ~ 1 0.5
effect give @a minecraft:darkness 4 0 true
kill @e[type=armor_stand,tag=bz.m1hunt]
kill @e[type=interaction,tag=bz.m1box]
summon minecraft:marker ~ ~-8 ~ {Tags:["bz.ent","bz.roomh"]}
scoreboard players set #roomT bz.var 36
