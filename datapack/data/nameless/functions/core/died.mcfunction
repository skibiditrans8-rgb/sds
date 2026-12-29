scoreboard players set @s bz.deaths 0
scoreboard players set #dead bz.var 1
function nameless:fx/js_stop
function nameless:fx/unfreeze
function nameless:fx/cap/cleanup
kill @e[type=armor_stand,tag=bz.m1watch]
kill @e[type=armor_stand,tag=bz.m1hunt]
kill @e[type=interaction,tag=bz.m1box]
scoreboard players set #ev bz.var 0
scoreboard players set #afterJs bz.var 0
