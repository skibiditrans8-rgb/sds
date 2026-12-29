execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 10 run tellraw @a {"text":"I smell smoke. Far away, someone has lit a campfire…","color":"gray","italic":true}
execute if score #t bz.state matches 10 run tellraw @a ["",{"text":"Goal: find the smoke above the campfire. ","color":"yellow"},{"text":"(/trigger bz.help shows the direction)","color":"gray"}]
execute if score #t bz.state matches 10.. run function nameless:ch2/new_camp
execute if score #t bz.state matches 10.. run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 10.. run scoreboard players set #t bz.state 0
