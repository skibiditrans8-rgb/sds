kill @e[type=armor_stand,tag=bz.m1watch]
scoreboard players set #mod bz.var 4
function nameless:util/rng
scoreboard players operation #hv bz.var = #rng bz.var
scoreboard players set #found bz.var 0
execute if score #hv bz.var matches 0 as @a[limit=1] at @s run function nameless:fig/find_m1front
execute if score #hv bz.var matches 1 as @a[limit=1] at @s run function nameless:fig/find_m1back
execute if score #hv bz.var matches 2 as @a[limit=1] at @s run function nameless:fig/find_m1side
execute if score #hv bz.var matches 3 run function nameless:m1/dark
execute if score #found bz.var matches 0 as @a[limit=1] at @s run function nameless:fig/find_m1sur
scoreboard players set #mod bz.var 4
function nameless:util/rng
execute if score #rng bz.var matches 0 run tag @e[type=armor_stand,tag=bz.m1hunt] add bz.m1fake
execute if score #chapter bz.state matches 12 if entity @e[type=armor_stand,tag=bz.m1hunt] run nameless fx @a hunt
