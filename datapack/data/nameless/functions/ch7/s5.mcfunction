execute unless entity @a[predicate=nameless:in_house] run function nameless:ch7/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch7/respawn
function nameless:fx/keep_dark
execute if score #t bz.state matches 24.. run function nameless:ch7/finish
