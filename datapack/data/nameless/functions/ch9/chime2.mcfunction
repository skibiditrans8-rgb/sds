playsound nameless:bell.yellow record @a -2.5 66 3.5 2 1
particle minecraft:dust 1.0 0.85 0.05 2.0 -2.5 66.5 3.5 0.2 0.2 0.2 0 20 force
execute if score #chapter bz.state matches 9 if score #step bz.state matches 5 run function nameless:ch9/note2
execute if score #chapter bz.state matches 9 if score #step bz.state matches ..3 run tellraw @a {"text":"A chime. I do not know yet in what order to play them.","color":"gray","italic":true}
