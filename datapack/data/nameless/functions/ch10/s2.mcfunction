execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
scoreboard players remove #light bz.var 1
execute if score #light bz.var matches 450 run function nameless:ch10/low
execute if score #light bz.var matches ..0 run function nameless:ch10/dark_attack
execute if score #relight bz.var matches 1.. run scoreboard players remove #relight bz.var 1
execute if score #relight bz.var matches 1 run function nameless:ch10/lamp_on
function nameless:ch10/meter
execute unless entity @e[type=armor_stand,tag=bz.stalker,tag=bz.rb] run scoreboard players remove #stT bz.var 1
execute if score #stT bz.var matches ..0 unless entity @e[type=armor_stand,tag=bz.stalker,tag=bz.rb] run function nameless:ch10/stalker_spawn
