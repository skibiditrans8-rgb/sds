execute if score #t bz.state matches 2 run time set 13000
execute if score #t bz.state matches 2 run weather clear
execute if score #t bz.state matches 30 run tellraw @a {"text":"Josiah is gone. What was his name? That cartographer...","color":"gray","italic":true}
execute if score #t bz.state matches 70 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_one hostile @s ^ ^ ^-12 2.0 0.8
execute if score #t bz.state matches 92 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_one hostile @s ^ ^ ^-12 2.0 0.8
execute if score #t bz.state matches 130.. run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 130.. run scoreboard players set #t bz.state 0
