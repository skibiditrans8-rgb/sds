execute if score #t bz.state matches 2 run nameless fx @a theend 320
execute if score #t bz.state matches 2 run function nameless:fx/freeze
execute if score #t bz.state matches 40 run execute as @a at @s run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.8 0.5
execute if score #t bz.state matches 90 run execute as @a at @s run playsound minecraft:block.bell.resonate master @s ~ ~ ~ 0.6 0.7
execute if score #t bz.state matches 325 run function nameless:fx/unfreeze
execute if score #t bz.state matches 325 run tellraw @a ["",{"text":"Thank you for playing NAMELESS.  ","color":"gray"},{"text":"[Play again from the beginning]","color":"aqua","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.help set 10"}}]
execute if score #t bz.state matches 325 run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 325 run scoreboard players set #t bz.state 0
