execute unless entity @a[predicate=nameless:in_missing] run function nameless:ch13/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch13/respawn
execute if score #t bz.state matches 1 run function nameless:grin/spawn
execute if score #t bz.state matches 30 run tellraw @a ["",{"text":"<???> ","color":"dark_gray"},{"text":"you opened the discs.","color":"dark_purple"}]
execute if score #t bz.state matches 80 run title @a times 10 60 20
execute if score #t bz.state matches 80 run title @a subtitle {"text":"it keeps what gets lost","color":"gray","italic":true}
execute if score #t bz.state matches 80 run title @a title {"text":"THE HOLLOW GRIN","color":"dark_purple"}
execute if score #t bz.state matches 120 run tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"Everything that gets lost comes to me.","color":"dark_purple"}]
execute if score #t bz.state matches 180 run tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"don't listen. it can't keep what someone remembers.","color":"light_purple"}]
execute if score #t bz.state matches 240 run tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"You remember him? I will make you forget your own name.","color":"dark_purple"}]
execute if score #t bz.state matches 300 run function nameless:grin/start_fight
execute if score #t bz.state matches 300 run scoreboard players set #step bz.state 2
execute if score #t bz.state matches 300 run scoreboard players set #t bz.state 0
