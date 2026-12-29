scoreboard players set #capS bz.var 2
scoreboard players set #capW bz.var 0
scoreboard players set #capSee bz.var 0
scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.mode 3
scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.hm 3
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:jumpscare.riser hostile @a ~ ~ ~ 2.0 1.0
