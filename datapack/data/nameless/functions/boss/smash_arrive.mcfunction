execute unless entity @e[type=marker,tag=bz.smk,distance=..3.4] facing entity @e[type=marker,tag=bz.smk,limit=1] feet rotated ~ 0 positioned as @e[type=marker,tag=bz.smk,limit=1] run tp @s ^ ^ ^-2.2 ~ 0
scoreboard players set #bSw bz.var 1
scoreboard players set #bT bz.var 54
scoreboard players set @s bz.mode 3
scoreboard players set @s bz.hm 25
playsound nameless:nameless.growl hostile @a ~ ~ ~ 2.5 0.6
