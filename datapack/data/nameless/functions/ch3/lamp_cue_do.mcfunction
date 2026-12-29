scoreboard players set #lampT bz.var 0
execute at @e[type=marker,tag=bz.lampM,tag=!bz.lit] if entity @a[distance=..30] run playsound nameless:nameless.whisper ambient @a ~ ~1.6 ~ 2.4 1.5
