scoreboard players set #seq bz.var 0
scoreboard players add #wrong bz.var 1
execute as @a at @s run playsound nameless:nameless.knock_one hostile @s ~ ~ ~ 0.8 0.6
title @a actionbar {"text":"✗ Wrong note — from the start. The music box will repeat the melody.","color":"red"}
execute if score #wrong bz.var matches 3 run function nameless:fx/js/static
execute if score #wrong bz.var matches 6 run tellraw @a {"text":"Hint: /trigger bz.help shows the order.","color":"gray"}
execute if score #wrong bz.var matches 8 run function nameless:fx/js/eyes
