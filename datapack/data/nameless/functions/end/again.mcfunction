scoreboard players set #again bz.var 0
execute if score #chapter bz.state matches 14 run scoreboard players set #again bz.var 1
execute if score #chapter bz.state matches 11 if score #ending bz.var matches 3 run scoreboard players set #again bz.var 1
execute if score #again bz.var matches 0 run tellraw @a {"text":"Finish the story first.","color":"gray"}
execute if score #again bz.var matches 1 run function nameless:end/again_do
