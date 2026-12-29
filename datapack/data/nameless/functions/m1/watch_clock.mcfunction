execute unless score #wNext bz.var matches 1.. run scoreboard players set #wNext bz.var 900
execute unless score #indim bz.var matches 1 unless score #cap bz.var matches 1..8 unless score #js bz.var matches 1.. unless entity @e[type=armor_stand,tag=bz.m1watch] run scoreboard players add #wT bz.var 1
execute if score #wT bz.var >= #wNext bz.var run function nameless:m1/watch_try
