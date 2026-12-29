scoreboard players add #wh bz.var 1
execute if score #wh bz.var matches 220.. run playsound nameless:nameless.whisper hostile @a ~ ~2 ~ 1.4 0.85
execute if score #wh bz.var matches 220.. run scoreboard players set #wh bz.var 0
execute if score #light bz.var matches 451.. run function nameless:path/orbit
execute if score #light bz.var matches 451.. run scoreboard players set @s bz.mode 1
execute if score #light bz.var matches 451.. run scoreboard players set @s bz.hm 1
execute if score #light bz.var matches ..450 facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run function nameless:boss/fstep_h
execute if score #light bz.var matches ..450 run scoreboard players set @s bz.mode 2
execute if score #light bz.var matches ..450 run scoreboard players set @s bz.hm 5
execute if entity @a[distance=..1.3] run function nameless:ch10/touch
