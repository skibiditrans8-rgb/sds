execute if score #ans bz.var matches 1 run function nameless:ch10/true_name
execute if score #ans bz.var matches 2 run function nameless:ch10/own_name
execute unless score #ans bz.var matches 1..2 run function nameless:ch10/ask_name
