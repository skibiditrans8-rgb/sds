execute unless entity @a[predicate=nameless:in_collapse] run function nameless:ch5/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch5/respawn
function nameless:ch5/drips
execute if score #t bz.state matches 30 run execute as @a at @s run playsound nameless:world.rumble hostile @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 30 run tellraw @a {"text":"The elevator jolts and starts to rise. Something howls behind me.","color":"gray","italic":true}
execute if score #t bz.state matches 130 run tellraw @a ["",{"text":"<???> ","color":"dark_gray"},{"text":"“Go, Ed! I'm holding the beam. I can't hold it for long.”","color":"yellow"}]
execute if score #t bz.state matches 240 run tellraw @a ["",{"text":"<Edmund> ","color":"dark_gray"},{"text":"“I'll come back for you. I'll knock three times and you'll know it's me.”","color":"aqua"}]
execute if score #t bz.state matches 350 run tellraw @a ["",{"text":"<???> ","color":"dark_gray"},{"text":"“I know. I'll be waiting.”","color":"yellow"}]
execute if score #t bz.state matches 450 run tellraw @a ["",{"text":"✦ Recovered letter of the name ","color":"aqua"},{"text":"(3/6): ","color":"gray"},{"text":"S","color":"gold","bold":true}]
execute if score #t bz.state matches 450 run execute as @a at @s run playsound nameless:world.memory player @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 560 run function nameless:fx/fade
execute if score #t bz.state matches 560 run execute as @a at @s run playsound nameless:world.teleport hostile @s ~ ~ ~ 0.8 1.0
execute if score #t bz.state matches 580.. run function nameless:ch5/finish
