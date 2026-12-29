scoreboard players set @s bz.id 0
execute positioned 0.5 64 7.5 if entity @a[distance=..9] run tp @s 0.5 64 -7.5 0 0
execute positioned 0.5 64 7.5 unless entity @a[distance=..9] run tp @s 0.5 64 7.5 180 0
