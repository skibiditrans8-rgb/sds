execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 2 run stopsound @a
execute if score #t bz.state matches 2 run scoreboard players set #amb bz.var 0
execute if score #t bz.state matches 2 run scoreboard players set #bSt bz.var 10
execute if score #t bz.state matches 2 run execute in nameless:threshold run setblock 0 65 0 minecraft:chain
execute if score #t bz.state matches 2 run effect give @a minecraft:darkness 10 0 true
execute if score #t bz.state matches 2 run function nameless:fx/freeze
execute if score #t bz.state matches 2 run scoreboard players set #bdP bz.var 0
execute if score #t bz.state matches 2 run scoreboard players set #bdT bz.var 0
execute if score #t bz.state matches 3.. run function nameless:ch10/bad_tick
