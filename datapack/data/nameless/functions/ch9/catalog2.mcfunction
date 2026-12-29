execute as @a at @s run playsound nameless:world.page player @s ~ ~ ~ 0.8 0.7
scoreboard players set #aCat bz.var 0
execute if score #aCat bz.var matches 0 if score #apg1 bz.var matches 0 run function nameless:ch9/card1
execute if score #aCat bz.var matches 0 if score #apg2 bz.var matches 0 run function nameless:ch9/card2
execute if score #aCat bz.var matches 0 if score #apg3 bz.var matches 0 run function nameless:ch9/card3
execute if score #aCat bz.var matches 0 if score #apg4 bz.var matches 0 run function nameless:ch9/card4
execute if score #aCat bz.var matches 0 if score #apg5 bz.var matches 0 run function nameless:ch9/card5
execute if score #aCat bz.var matches 0 if score #apg6 bz.var matches 0 run function nameless:ch9/card6
