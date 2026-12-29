playsound nameless:bell.green record @a 5.5 66 1.5 2 1
particle minecraft:dust 0.15 0.95 0.25 2.0 5.5 66.5 1.5 0.2 0.2 0.2 0 20 force
execute if score #chapter bz.state matches 9 if score #step bz.state matches 5 run function nameless:ch9/note4
execute if score #chapter bz.state matches 9 if score #step bz.state matches ..3 run tellraw @a {"text":"A chime. I do not know yet in what order to play them.","color":"gray","italic":true}
