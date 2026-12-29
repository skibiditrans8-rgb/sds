scoreboard players set #mod bz.var 600
function nameless:util/rng
scoreboard players operation #aAmb bz.var = #rng bz.var
scoreboard players add #aAmb bz.var 900
scoreboard players operation #aTmp bz.var = #pages bz.var
scoreboard players set #aK bz.var 70
scoreboard players operation #aTmp bz.var *= #aK bz.var
scoreboard players operation #aAmb bz.var -= #aTmp bz.var
scoreboard players set #mod bz.var 5
function nameless:util/rng
execute if score #rng bz.var matches 0 run execute as @a at @s run playsound nameless:world.lantern block @s ^ ^ ^-7 0.9 0.5
execute if score #rng bz.var matches 0 run execute as @a at @s run playsound minecraft:block.chest.close ambient @s ^ ^ ^-7 1.0 0.5
execute if score #rng bz.var matches 1 run execute as @a at @s run playsound nameless:nameless.whisper hostile @s ^ ^ ^-3 0.8 0.9
execute if score #rng bz.var matches 2 run execute as @a at @s run playsound nameless:nameless.knock_one hostile @s ^ ^ ^12 1.0 0.7
execute if score #rng bz.var matches 3 run execute as @a at @s run playsound nameless:monster.scream_far hostile @s ^ ^ ^25 0.8 0.9
execute if score #rng bz.var matches 4 run execute as @a at @s run playsound minecraft:item.book.page_turn ambient @s ^2 ^ ^-3 1.0 0.5
