execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 600.. run function nameless:ch10/ask_forgive
execute if score #t bz.state matches 600.. run scoreboard players set #t bz.state 0
