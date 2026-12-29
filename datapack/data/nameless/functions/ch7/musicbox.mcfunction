execute if score #chapter bz.state matches 7 if score #loop bz.var matches 3 run function nameless:ch7/wind
execute if score #chapter bz.state matches 7 unless score #loop bz.var matches 3 run tellraw @a {"text":"The spring is slack. It stays silent.","color":"gray","italic":true}
