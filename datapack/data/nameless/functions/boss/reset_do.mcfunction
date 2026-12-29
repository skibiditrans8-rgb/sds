function nameless:boss/clear
function nameless:boss/consts
function nameless:boss/br_restore
scoreboard players set #bSt bz.var 8
scoreboard players set #bPh bz.var 1
scoreboard players set #bHP bz.var 600
scoreboard players set #fbHint bz.var 0
scoreboard players set #bT bz.var 0
scoreboard players set #bDp bz.var 0
scoreboard players set #bRetry bz.var 1
scoreboard players set #knockOn bz.var 0
scoreboard players set #knocks bz.var 0
scoreboard players set #amb bz.var 0
stopsound @a
function nameless:ch10/lamp_on
scoreboard players set #step bz.state 3
scoreboard players set #t bz.state 0
scoreboard players set #t bz.state 140
tellraw @a {"text":"The stones are silent again. The name still stands on them — knock, and he will come back.","color":"gray","italic":true}
