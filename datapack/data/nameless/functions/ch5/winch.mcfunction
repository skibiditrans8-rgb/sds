execute if score #chapter bz.state matches 5 if score #step bz.state matches 2 run tellraw @a {"text":"The winch is dismantled. Parts are missing (in the side rooms).","color":"gray"}
execute if score #chapter bz.state matches 5 if score #step bz.state matches 3 run function nameless:ch5/start_chase
