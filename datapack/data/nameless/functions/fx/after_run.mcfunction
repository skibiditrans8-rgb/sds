scoreboard players operation #aj bz.var = #afterJs bz.var
scoreboard players set #afterJs bz.var 0
execute if score #aj bz.var matches 1 run function nameless:ch3/after_caught
execute if score #aj bz.var matches 2 run function nameless:ch5/heard_end
execute if score #aj bz.var matches 3 run function nameless:ch5/chase_after
execute if score #aj bz.var matches 5 run function nameless:ch7/after_turned
execute if score #aj bz.var matches 4 run function nameless:ch7/after_end
execute if score #aj bz.var matches 6 run function nameless:ch9/after_taken
execute if score #aj bz.var matches 8 run function nameless:ch10/after_touch
