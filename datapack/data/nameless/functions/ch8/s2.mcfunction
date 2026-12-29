execute unless entity @a[predicate=nameless:in_overworld] run scoreboard players remove #t bz.state 1
execute if score #t bz.state matches 2 run function nameless:ch8/new_door
execute if score #t bz.state matches 2 run tellraw @a {"text":"I hear a melody. It is coming from… a door? Standing alone in the middle of nowhere.","color":"gray","italic":true}
execute if score #t bz.state matches 2 run tellraw @a ["",{"text":"Goal: walk to the door. ","color":"yellow"},{"text":"(/trigger bz.help shows the direction)","color":"gray"}]
execute if score #t bz.state matches 40.. unless entity @e[type=marker,tag=bz.door] run function nameless:ch8/new_door
execute if score #t bz.state matches 300.. run function nameless:ch8/melody
execute at @e[type=marker,tag=bz.door] if entity @a[distance=..6] if score #t bz.state matches 3.. run function nameless:ch8/near
