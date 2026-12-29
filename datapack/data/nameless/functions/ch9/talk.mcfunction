execute if score #chapter bz.state matches 9 if score #step bz.state matches 1 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“Wait…”","color":"aqua"}]
execute if score #chapter bz.state matches 9 if score #step bz.state matches 2 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“The pages. Six of them. Bring me what they remember.”","color":"aqua"}]
execute if score #chapter bz.state matches 9 if score #step bz.state matches 2 run function nameless:ch9/page_count
execute if score #chapter bz.state matches 9 if score #step bz.state matches 5 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“Listen to the music box. Watch which chime answers.”","color":"aqua"}]
execute if score #chapter bz.state matches 9 if score #step bz.state matches 3 run function nameless:ch9/to_bells
