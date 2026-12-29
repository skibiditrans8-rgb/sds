execute if score #gT bz.var matches 1 run kill @e[type=marker,tag=bz.lmk]
execute if score #gT bz.var matches 1 run execute at @a[limit=1,sort=nearest] run summon minecraft:marker ~ 64 ~ {Tags:["bz.ent","bz.lmk","bz.lv_missing"]}
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.mode 17
execute if score #gT bz.var matches 1 run scoreboard players set @s bz.hm 8
execute if score #gT bz.var matches 1 run playsound minecraft:entity.ravager.roar hostile @a ~ ~ ~ 2.4 0.6
execute at @s facing entity @e[type=marker,tag=bz.lmk,limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #gT bz.var matches 1 at @e[type=marker,tag=bz.lmk] run function nameless:grin/ring
execute if score #gT bz.var matches 5 at @e[type=marker,tag=bz.lmk] run function nameless:grin/ring
execute if score #gT bz.var matches 9 at @e[type=marker,tag=bz.lmk] run function nameless:grin/ring
execute if score #gT bz.var matches 13 at @e[type=marker,tag=bz.lmk] run function nameless:grin/ring
execute if score #gT bz.var matches 17 at @e[type=marker,tag=bz.lmk] run function nameless:grin/ring
execute if score #gT bz.var matches 21 at @e[type=marker,tag=bz.lmk] run function nameless:grin/ring
execute if score #gT bz.var matches 22.. run function nameless:grin/to4
