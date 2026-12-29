function nameless:fx/blink
scoreboard players add #loop bz.var 1
scoreboard players set #ev bz.var 0
kill @e[type=armor_stand,tag=bz.stander]
execute if score #loop bz.var matches 1 run function nameless:ch7/loop1
execute if score #loop bz.var matches 2 run function nameless:ch7/loop2
execute if score #loop bz.var matches 3 run function nameless:ch7/loop3
execute if score #loop bz.var matches 4 run function nameless:ch7/loop4
execute if score #loop bz.var matches 5 run function nameless:ch7/loop5
execute if score #loop bz.var matches 6 run function nameless:ch7/loop6
