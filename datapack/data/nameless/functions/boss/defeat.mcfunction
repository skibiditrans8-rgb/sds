scoreboard players set #bSt bz.var 7
scoreboard players set #bDp bz.var 0
scoreboard players set #bHP bz.var 0
function nameless:boss/bar
kill @e[type=interaction,tag=bz.bhit]
kill @e[type=item_display,tag=bz.fb]
kill @e[type=minecraft:interaction,tag=bz.fbx]
kill @e[type=marker,tag=bz.lmark]
kill @e[type=marker,tag=bz.smk]
bossbar set nameless:boss visible false
stopsound @a record
execute as @a at @s run playsound nameless:boss.stun hostile @s ~ ~ ~ 1.5 0.6
execute as @a at @s run playsound nameless:boss.roar hostile @s ~ ~ ~ 1.5 0.5
scoreboard players set #step bz.state 6
scoreboard players set #t bz.state 0
