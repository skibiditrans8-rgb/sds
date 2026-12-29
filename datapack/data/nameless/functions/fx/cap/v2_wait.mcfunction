scoreboard players add #capW bz.var 1
execute if score #capW bz.var matches 6 unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/fallback
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run function nameless:fx/cap/seen
execute if score #look bz.var matches 1 run scoreboard players add #capSee bz.var 1
execute if score #capSee bz.var matches 12.. run function nameless:fx/cap/v2_go
execute if score #capW bz.var matches 150.. run function nameless:fx/cap/v2_go
