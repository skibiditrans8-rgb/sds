execute if score #gT bz.var matches 1 run scoreboard players set @s bz.mode 25
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.hm 3
execute if score #gT bz.var matches 1 run playsound minecraft:entity.ender_dragon.flap hostile @a ~ ~ ~ 2.4 0.6
execute if score #gT bz.var matches 1 run playsound minecraft:item.trident.riptide_1 hostile @a ~ ~ ~ 2 0.6
scoreboard players set #near bz.var 0
execute at @s positioned ~ 64 ~ if entity @e[type=marker,tag=bz.lmk,distance=..0.9] run scoreboard players set #near bz.var 1
execute if score #near bz.var matches 0 at @s facing entity @e[type=marker,tag=bz.lmk,limit=1] feet rotated ~ 0 run tp @s ^ ^ ^0.8 ~ 0
execute if score #gT bz.var matches 1..9 at @s run tp @s ~ ~0.38 ~
execute if score #gT bz.var matches 10..18 at @s run tp @s ~ ~-0.38 ~
execute if score #gT bz.var matches 8 run function nameless:grin/ring_at
execute if score #gT bz.var matches 18.. run function nameless:grin/land
