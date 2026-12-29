function nameless:boss/br_off
execute if score #bPh bz.var matches 1 run scoreboard players set #bBrCd bz.var 140
execute if score #bPh bz.var matches 2 run scoreboard players set #bBrCd bz.var 160
execute if score #bPh bz.var matches 3 run scoreboard players set #bBrCd bz.var 180
execute if score #bHP bz.var <= #bGoal bz.var run function nameless:boss/phase_up
execute unless score #bHP bz.var <= #bGoal bz.var run function nameless:boss/get_up
