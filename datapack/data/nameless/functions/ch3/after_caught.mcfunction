function nameless:ch3/respawn
execute if score #lamps bz.var matches 1.. run tellraw @a {"text":"It got you. You wake up at the last lit lantern.","color":"gray"}
execute if score #lamps bz.var matches 0 run tellraw @a {"text":"It got you. You wake up at the start of the path.","color":"gray"}
