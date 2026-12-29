scoreboard players remove #windBack bz.var 1
execute if score #windBack bz.var matches 0 if score #amb bz.var matches 0 run scoreboard players operation #amb bz.var = #ambSaved bz.var
