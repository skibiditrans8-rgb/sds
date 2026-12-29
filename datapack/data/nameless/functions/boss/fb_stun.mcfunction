function nameless:boss/stun
scoreboard players set #bT bz.var 80
scoreboard players remove #bHP bz.var 20
execute if score #bHP bz.var <= #bGoal bz.var run scoreboard players operation #bHP bz.var = #bGoal bz.var
execute if score #bHP bz.var = #bGoal bz.var run scoreboard players add #bHP bz.var 1
function nameless:boss/bar
title @a actionbar {"text":"His own fire stuns him - strike NOW! Jump and hit on the way down!","color":"gold"}
