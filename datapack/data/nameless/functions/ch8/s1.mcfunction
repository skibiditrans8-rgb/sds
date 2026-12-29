execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 1500.. run scoreboard players set #scares bz.var 0
execute if score #t bz.state matches 1500.. run scoreboard players set #step bz.state 2
execute if score #t bz.state matches 1500.. run scoreboard players set #t bz.state 0
