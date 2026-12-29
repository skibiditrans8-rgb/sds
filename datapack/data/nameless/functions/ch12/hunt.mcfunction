execute unless entity @e[type=armor_stand,tag=bz.m1hunt] run scoreboard players add #huntT bz.var 1
execute if score #huntT bz.var >= #huntNext bz.var run function nameless:ch12/hunt_now
