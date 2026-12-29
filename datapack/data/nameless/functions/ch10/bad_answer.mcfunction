execute if score #ans bz.var matches 5 run function nameless:ch10/bad_retry
execute if score #ans bz.var matches 6 run function nameless:ch10/bad_end
execute unless score #ans bz.var matches 5..6 run function nameless:ch10/bad_ask
