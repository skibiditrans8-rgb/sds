execute if score #t bz.state matches 2 run time set 14000
execute if score #t bz.state matches 2 run weather clear
execute if score #t bz.state matches 2 run effect clear @a minecraft:blindness
execute if score #t bz.state matches 2 run effect clear @a minecraft:darkness
execute if score #t bz.state matches 60 run tellraw @a {"text":"It is quiet. I cannot remember what I came here for.","color":"gray","italic":true}
execute if score #t bz.state matches 240 run title @a times 20 100 40
execute if score #t bz.state matches 240 run title @a subtitle {"text":"Nobody remembers your name.","color":"gray","italic":true}
execute if score #t bz.state matches 240 run title @a title {"text":"BAD ENDING","color":"dark_red"}
execute if score #t bz.state matches 420 run tellraw @a {"text":"Thank you for playing Nameless.","color":"dark_red"}
execute if score #t bz.state matches 420 run tellraw @a ["",{"text":"Want another try? ","color":"gray","italic":true},{"text":"[Face him again]","color":"aqua","underlined":true,"clickEvent":{"action":"run_command","value":"/trigger bz.help set 10"}}]
execute if score #t bz.state matches 520 run title @a times 20 90 30
execute if score #t bz.state matches 520 run title @a subtitle {"text":"To be continued...","color":"gray","italic":true}
execute if score #t bz.state matches 520 run title @a title {"text":""}
execute if score #t bz.state matches 660.. run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 660.. run scoreboard players set #t bz.state 0
