playsound nameless:bell.blue record @a 3.5 66 3.5 2 1
particle minecraft:dust 0.15 0.35 1.0 2.0 3.5 66.5 3.5 0.2 0.2 0.2 0 20 force
execute if score #chapter bz.state matches 9 if score #step bz.state matches 5 run function nameless:ch9/note3
execute if score #chapter bz.state matches 9 if score #step bz.state matches ..3 run tellraw @a {"text":"A chime. I do not know yet in what order to play them.","color":"gray","italic":true}
