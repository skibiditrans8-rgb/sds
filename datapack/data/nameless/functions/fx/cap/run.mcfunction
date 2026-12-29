scoreboard players add #capT bz.var 1
execute if score #capV bz.var matches 1 run function nameless:fx/cap/v1
execute if score #capV bz.var matches 2 run function nameless:fx/cap/v2
execute if score #capV bz.var matches 3 run function nameless:fx/cap/v3
execute if score #capV bz.var matches 4 run function nameless:fx/cap/v4
execute if score #capV bz.var matches 5 run function nameless:fx/cap/v5
execute if score #capV bz.var matches 6 run function nameless:fx/cap/v6
execute if score #capV bz.var matches 7 run function nameless:fx/cap/v7
execute if score #capV bz.var matches 8 run function nameless:fx/cap/v8
execute if score #capT bz.var matches 1100.. run function nameless:fx/cap/force
execute if entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run scoreboard players set #capGone bz.var 0
execute if score #capT bz.var matches 1.. unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run scoreboard players add #capGone bz.var 1
execute if score #cap bz.var matches 1 if score #capGone bz.var matches 260.. run function nameless:fx/cap/force
