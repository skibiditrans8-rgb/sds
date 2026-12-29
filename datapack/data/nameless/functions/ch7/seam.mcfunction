execute at @s run tp @s ~-8 ~ ~-27
scoreboard players set #t bz.state 0
scoreboard players operation #loopNow bz.var = #loop bz.var
execute if score #loopNow bz.var matches 0..2 run function nameless:ch7/advance
execute if score #loopNow bz.var matches 3 if score #box bz.var matches 1 run function nameless:ch7/advance
execute if score #loopNow bz.var matches 3 if score #box bz.var matches 0 run tellraw @a {"text":"The same corridor again. Behind the open door something is waiting for me.","color":"gray","italic":true}
execute if score #loopNow bz.var matches 4 run function nameless:ch7/advance
execute if score #loopNow bz.var matches 5 if score #key bz.var matches 1 run function nameless:ch7/advance
execute if score #loopNow bz.var matches 5 if score #key bz.var matches 0 run tellraw @a {"text":"Still the same. Something was left in that second room.","color":"gray","italic":true}
execute if score #loopNow bz.var matches 6 run tellraw @a {"text":"The house will not let me go until I see the third room.","color":"gray","italic":true}
