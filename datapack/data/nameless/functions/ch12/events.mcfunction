execute if score #ev bz.var matches 1.. run function nameless:ch12/ev_tick
execute unless score #ev bz.var matches 1.. unless entity @e[type=armor_stand,tag=bz.m1hunt] unless entity @e[type=marker,tag=bz.roomh] run scoreboard players add #evW bz.var 1
execute unless score #ev bz.var matches 1.. if score #evW bz.var >= #evNext bz.var unless score #cap bz.var matches 1..8 as @a[limit=1] at @s if predicate nameless:in_overworld run function nameless:ch12/ev_start
