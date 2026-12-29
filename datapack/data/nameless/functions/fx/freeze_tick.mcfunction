execute if score #frozen bz.var matches 1 at @e[type=marker,tag=bz.freezespot] if block ~ ~-0.5 ~ #nameless:passable run kill @e[type=marker,tag=bz.freezespot]
execute if score #frozen bz.var matches 1 unless entity @e[type=marker,tag=bz.freezespot] at @a[limit=1,nbt={OnGround:1b}] run summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.freezespot"]}
execute if score #frozen bz.var matches 1 as @a[limit=1] at @s at @e[type=marker,tag=bz.freezespot,limit=1,distance=..6] unless entity @s[distance=..0.3] run tp @s ~ ~ ~
execute if score #frozen bz.var matches 1 run effect give @a[limit=1] minecraft:slow_falling 2 0 true
