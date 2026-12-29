scoreboard players set #capS bz.var 2
function nameless:fx/blink
function nameless:fx/cap/spawn_close
scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.id 3
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] at @s run playsound nameless:monster.scream_far hostile @a ~ ~ ~ 4.0 1.1
execute unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/force
