execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 60 run tellraw @a {"text":"The knocking has stopped.","color":"gray","italic":true}
execute if score #t bz.state matches 200.. run function nameless:fx/capture_start
execute if score #t bz.state matches 200.. run scoreboard players set #step bz.state 5
execute if score #t bz.state matches 200.. run scoreboard players set #t bz.state 0
