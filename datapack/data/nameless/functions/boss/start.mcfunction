function nameless:boss/consts
scoreboard players set #bHP bz.var 600
scoreboard players set #fbHint bz.var 0
scoreboard players set #bPh bz.var 1
scoreboard players set #bSt bz.var 0
scoreboard players set #bT bz.var 0
scoreboard players set #bAtk bz.var 25
scoreboard players set #bDash bz.var 300
scoreboard players set #bFire bz.var 100
scoreboard players set #bLeap bz.var 220
scoreboard players set #bScr bz.var 60
scoreboard players set #bFightT bz.var 0
scoreboard players set #bBrCd bz.var 0
scoreboard players set #bGl bz.var 0
scoreboard players set #bNc bz.var 0
scoreboard players set #bSince bz.var 12
scoreboard players set #bPulse bz.var 0
scoreboard players set #bGoal bz.var 400
scoreboard players set #bMus bz.var 0
function nameless:boss/br_restore
bossbar remove nameless:boss
bossbar add nameless:boss {"text":"The Nameless","color":"red"}
bossbar set nameless:boss color red
bossbar set nameless:boss style notched_6
bossbar set nameless:boss max 600
bossbar set nameless:boss players @a
bossbar set nameless:boss visible true
function nameless:boss/bar
