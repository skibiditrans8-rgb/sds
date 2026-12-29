execute facing entity @e[type=marker,tag=bz.smk,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #bT bz.var matches 52 run scoreboard players set @s bz.mode 3
execute if score #bT bz.var matches 52 run scoreboard players set @s bz.hm 25
execute if score #bT bz.var matches 36 run scoreboard players set @s bz.mode 3
execute if score #bT bz.var matches 36 run scoreboard players set @s bz.hm 25
execute if score #bT bz.var matches 20 run scoreboard players set @s bz.mode 3
execute if score #bT bz.var matches 20 run scoreboard players set @s bz.hm 25
execute if score #bT bz.var matches 44 run function nameless:boss/smash_hit
execute if score #bT bz.var matches 28 run function nameless:boss/smash_hit
execute if score #bT bz.var matches 12 run function nameless:boss/smash_break
execute if score #bT bz.var matches ..0 run function nameless:boss/smash_end
