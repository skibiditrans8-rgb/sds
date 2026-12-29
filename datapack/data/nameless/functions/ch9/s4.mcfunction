execute unless entity @a[predicate=nameless:in_archive] run function nameless:ch9/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..40 run function nameless:ch9/respawn
function nameless:fx/keep_dark
execute unless entity @e[type=armor_stand,tag=bz.edmund_lv,tag=bz.rb] run function nameless:ch9/spawn_edmund
execute if score #t bz.state matches 20 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“When I forgot his name, only the melody was left to me.”","color":"aqua"}]
execute if score #t bz.state matches 130 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“The Archive gives back what it hid to whoever plays it.”","color":"aqua"}]
execute if score #t bz.state matches 240 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“Play the first six notes of the music box on the chimes.”","color":"aqua"}]
execute if score #t bz.state matches 310 run tellraw @a ["",{"text":"Goal: play the melody on the 4 chimes. ","color":"yellow"},{"text":"The music box (right-click) repeats it — watch which chime flashes.","color":"gray"}]
execute if score #t bz.state matches 330.. run scoreboard players set #mel bz.var 1
execute if score #t bz.state matches 330.. run scoreboard players set #step bz.state 5
execute if score #t bz.state matches 330.. run scoreboard players set #t bz.state 0
