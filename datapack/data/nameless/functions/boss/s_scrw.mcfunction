execute if score #bT bz.var matches 15.. run execute facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
scoreboard players set @s bz.mode 13
scoreboard players set @s bz.hm 11
execute at @s positioned ^ ^2.3 ^0.9 run particle minecraft:portal ~ ~ ~ 0 0 0 1.4 12 force
execute if score #bT bz.var matches ..14 run function nameless:boss/scr_line
execute if score #bT bz.var matches 14 run playsound minecraft:block.note_block.bass hostile @a ~ ~ ~ 2.5 0.5
execute if score #bT bz.var matches ..0 run function nameless:boss/scr_go
