execute if score #chapter bz.state matches 7 if score #step bz.state matches 2 if score #loop bz.var matches 6 run function nameless:ch7/take_scarf
execute if score #chapter bz.state matches 7 unless score #loop bz.var matches 6 run tellraw @a {"text":"A red scarf. Something is embroidered on it, but the house will not let me see it. Not yet.","color":"gray","italic":true}
