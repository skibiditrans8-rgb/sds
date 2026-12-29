execute unless entity @a[predicate=nameless:in_house] run function nameless:ch7/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch7/respawn
function nameless:fx/keep_dark
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 1 66 3 minecraft:air
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 0 66 3 minecraft:lantern[hanging=true]
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 9 66 30 minecraft:air
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 8 66 30 minecraft:lantern[hanging=true]
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 1 66 9 minecraft:air
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 2 66 9 minecraft:lantern[hanging=true]
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 1 66 15 minecraft:air
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 0 66 15 minecraft:lantern[hanging=true]
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 1 66 21 minecraft:air
execute if score #t bz.state matches 10 run execute in nameless:house run setblock 2 66 21 minecraft:lantern[hanging=true]
execute if score #t bz.state matches 10 run execute in nameless:house run setblock -7 66 -6 minecraft:air
execute if score #t bz.state matches 10 run execute in nameless:house run setblock -6 66 -6 minecraft:lantern[hanging=true]
execute if score #t bz.state matches 30 run title @a times 20 70 30
execute if score #t bz.state matches 30 run title @a subtitle {"text":"Chapter III","color":"dark_gray","italic":true}
execute if score #t bz.state matches 30 run title @a title {"text":"The House That Forgot","color":"white"}
execute if score #t bz.state matches 180 run tellraw @a {"text":"An ordinary house. A corridor, ticking, the smell of wood… As if I used to live here.","color":"gray","italic":true}
execute if score #t bz.state matches 280 run tellraw @a {"text":"Goal: walk straight ahead and look around. The house will forget.","color":"yellow"}
execute if score #t bz.state matches 290.. run scoreboard players set #step bz.state 2
execute if score #t bz.state matches 290.. run scoreboard players set #t bz.state 0
