execute if score #ans bz.var matches 3 run function nameless:ch10/forgive
execute if score #ans bz.var matches 4 run function nameless:ch10/forget
execute unless score #ans bz.var matches 3..4 run function nameless:ch10/ask_forgive
