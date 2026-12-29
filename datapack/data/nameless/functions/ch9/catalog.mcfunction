execute if score #chapter bz.state matches 9 if score #step bz.state matches 2 run function nameless:ch9/catalog2
execute if score #chapter bz.state matches 9 unless score #step bz.state matches 2 run tellraw @a {"text":"The drawers are empty. Every card has been answered.","color":"gray","italic":true}
