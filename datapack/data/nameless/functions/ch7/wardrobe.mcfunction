execute if score #chapter bz.state matches 7 if score #loop bz.var matches 5 if score #key bz.var matches 0 run function nameless:ch7/get_key
execute if score #chapter bz.state matches 7 unless score #loop bz.var matches 5 run tellraw @a {"text":"An empty wardrobe. It smells of lamp smoke.","color":"gray","italic":true}
