scoreboard players set #bSt bz.var 2
scoreboard players set #bT bz.var 34
scoreboard players set @s bz.mode 3
scoreboard players set @s bz.hm 3
execute if score #bPh bz.var matches 1 at @s positioned ^ ^2.4 ^0.9 facing entity @a[limit=1] eyes rotated ~0 ~ run function nameless:boss/fb_make
execute if score #bPh bz.var matches 2 at @s positioned ^ ^2.4 ^0.9 facing entity @a[limit=1] eyes rotated ~-14 ~ run function nameless:boss/fb_make
execute if score #bPh bz.var matches 2 at @s positioned ^ ^2.4 ^0.9 facing entity @a[limit=1] eyes rotated ~14 ~ run function nameless:boss/fb_make
execute if score #bPh bz.var matches 3 at @s positioned ^ ^2.4 ^0.9 facing entity @a[limit=1] eyes rotated ~-18 ~ run function nameless:boss/fb_make
execute if score #bPh bz.var matches 3 at @s positioned ^ ^2.4 ^0.9 facing entity @a[limit=1] eyes rotated ~0 ~ run function nameless:boss/fb_make
execute if score #bPh bz.var matches 3 at @s positioned ^ ^2.4 ^0.9 facing entity @a[limit=1] eyes rotated ~18 ~ run function nameless:boss/fb_make
playsound minecraft:entity.ghast.shoot hostile @a ~ ~ ~ 3 0.7
playsound nameless:nameless.growl hostile @a ~ ~ ~ 2.0 0.8
particle minecraft:large_smoke ~ ~2.4 ~ 0.3 0.3 0.3 0.05 12 force
execute if score #bPh bz.var matches 1 run scoreboard players set #bFire bz.var 170
execute if score #bPh bz.var matches 2 run scoreboard players set #bFire bz.var 140
execute if score #bPh bz.var matches 3 run scoreboard players set #bFire bz.var 110
