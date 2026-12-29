execute as @a[limit=1] at @s run function nameless:fx/cap/high
execute unless score #high bz.var matches 1 run function nameless:fx/cap/do_behind
execute if score #high bz.var matches 1 unless entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/do_behind
execute if score #high bz.var matches 1 if entity @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] run function nameless:fx/cap/rush
