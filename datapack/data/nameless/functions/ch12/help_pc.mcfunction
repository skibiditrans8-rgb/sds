execute unless score #chapter bz.state matches 12 run tellraw @a {"text":"There is nothing to get back right now.","color":"gray"}
execute if score #chapter bz.state matches 12 run function nameless:ch12/recover
