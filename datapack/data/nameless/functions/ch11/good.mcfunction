execute if score #t bz.state matches 2 run time set 0
execute if score #t bz.state matches 2 run weather clear
execute if score #t bz.state matches 2 run execute as @a at @s run playsound nameless:music.ending_good record @s ~ ~ ~ 1.0 1.0
execute if score #t bz.state matches 40 run tellraw @a {"text":"The sun is rising. Someone knocked... and someone opened.","color":"gray","italic":true}
execute if score #t bz.state matches 60 run give @a minecraft:lantern{display:{Name:'{"text":"Josiah\'s Lantern","color":"gold","italic":false}',Lore:['{"text":"“I will light one more. It is easy to get lost in the dark.”","color":"gray"}']}} 1
execute if score #t bz.state matches 90.. run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 90.. run scoreboard players set #t bz.state 0
