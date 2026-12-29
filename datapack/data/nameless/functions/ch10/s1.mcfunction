execute unless entity @a[predicate=nameless:in_threshold] run function nameless:ch10/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch10/respawn
execute if score #t bz.state matches 30 run title @a times 20 70 30
execute if score #t bz.state matches 30 run title @a subtitle {"text":"Chapter V","color":"dark_gray","italic":true}
execute if score #t bz.state matches 30 run title @a title {"text":"The Threshold","color":"white"}
execute if score #t bz.state matches 180 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“I left him here. Beneath this beam.”","color":"aqua"}]
execute if score #t bz.state matches 290 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“Lay his name on the stones — from I to VI. The letters, in the order they came back to you.”","color":"aqua"}]
execute if score #t bz.state matches 420 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“And watch the light. When the lantern dies, he will come for you.”","color":"aqua"}]
execute if score #t bz.state matches 490 run tellraw @a ["",{"text":"Goal: spell the name on the 6 stones (right-click changes the letter). ","color":"yellow"},{"text":"Feed the lantern in the middle (right-click) before it dies.","color":"gray"}]
execute if score #t bz.state matches 500.. run function nameless:ch10/stalker_spawn
execute if score #t bz.state matches 500.. run scoreboard players set #step bz.state 2
execute if score #t bz.state matches 500.. run scoreboard players set #t bz.state 0
