execute if score #evT bz.var matches 600 run scoreboard players set #evLen bz.var 1000
execute if score #evT bz.var matches 600 run tellraw @a {"text":"He is here. Do not come out.","color":"gray","italic":true}
execute if score #evT bz.var matches 600..999 if score #m10 bz.var matches 0 as @a[limit=1] at @s if predicate nameless:in_overworld positioned over motion_blocking_no_leaves if entity @s[distance=..1.2] run function nameless:ch12/ev_fail
execute if score #evT bz.var matches 620 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~6 ~ ~0 1.3 0.6
execute if score #evT bz.var matches 640 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~5 ~ ~3 1.3 0.6
execute if score #evT bz.var matches 665 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~2 ~ ~5 1.3 0.6
execute if score #evT bz.var matches 700 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~-2 ~ ~5 1.3 0.6
execute if score #evT bz.var matches 730 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~-5 ~ ~2 1.3 0.6
execute if score #evT bz.var matches 775 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~-4 ~ ~-3 1.3 0.6
execute if score #evT bz.var matches 820 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~0 ~ ~-5 1.3 0.6
execute if score #evT bz.var matches 870 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~3 ~ ~-3 1.3 0.6
execute if score #evT bz.var matches 930 as @a at @s run playsound minecraft:block.gravel.step hostile @s ~4 ~ ~1 1.3 0.6
execute if score #evT bz.var matches 800 as @a at @s run playsound nameless:nameless.breath hostile @s ~1 ~1 ~-2 1.5 0.7
execute if score #evT bz.var matches 880 as @a at @s run playsound nameless:nameless.knock_one hostile @s ~ ~2 ~ 1.6 0.6
execute if score #evT bz.var matches ..599 if score #m20 bz.var matches 0 run title @a actionbar ["",{"text":"Get under a roof  ","color":"gray"},{"score":{"name":"#left","objective":"bz.var"},"color":"red"},{"text":"s","color":"red"}]
execute if score #evT bz.var matches 600.. if score #m20 bz.var matches 0 run title @a actionbar ["",{"text":"Do not come out  ","color":"gray"},{"score":{"name":"#left","objective":"bz.var"},"color":"red"},{"text":"s","color":"red"}]
execute if score #ev bz.var matches 2 if score #evT bz.var matches 1000.. run function nameless:ch12/ev_ok
