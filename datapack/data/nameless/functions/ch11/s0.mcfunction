execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #ending bz.var matches 1 run function nameless:ch11/good
execute if score #ending bz.var matches 2 run function nameless:ch11/dark
execute if score #ending bz.var matches 3 run function nameless:ch11/bad
