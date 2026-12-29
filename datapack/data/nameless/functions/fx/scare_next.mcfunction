scoreboard players set #mod bz.var 600
function nameless:util/rng
scoreboard players operation #scareT bz.var = #rng bz.var
scoreboard players add #scareT bz.var 500
execute if score #scares bz.var matches 2 run scoreboard players remove #scareT bz.var 300
execute if score #scares bz.var matches 1 if entity @a[predicate=nameless:in_overworld] run function nameless:fx/scare_pick
execute if score #scares bz.var matches 2 unless entity @a[predicate=nameless:in_overworld] run function nameless:fx/scare_pick_dim
