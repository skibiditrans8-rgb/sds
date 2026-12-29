scoreboard players set #rjP bz.var 0
execute if score #pending bz.var matches 1 run function nameless:end/fail_reset
execute if score #pending bz.var matches 2 run function nameless:end/won_reset
