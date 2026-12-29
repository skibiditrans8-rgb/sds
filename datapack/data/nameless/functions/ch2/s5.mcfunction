execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 220 run tellraw @a {"text":"The air feels heavy. Something is about to happen…","color":"gray","italic":true}
execute if score #t bz.state matches 420.. run function nameless:fx/capture_start
execute if score #t bz.state matches 420.. run scoreboard players set #step bz.state 6
execute if score #t bz.state matches 420.. run scoreboard players set #t bz.state 0
