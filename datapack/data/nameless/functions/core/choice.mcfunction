scoreboard players operation #ans bz.var = @s bz.choice
scoreboard players set @s bz.choice 0
scoreboard players operation #askStep bz.var = #step bz.state
execute if score #chapter bz.state matches 10 if score #askStep bz.var matches 7 run function nameless:ch10/name_answer
execute if score #chapter bz.state matches 10 if score #askStep bz.var matches 9 run function nameless:ch10/forgive_answer
execute if score #chapter bz.state matches 10 if score #askStep bz.var matches 21 run function nameless:ch10/bad_answer
