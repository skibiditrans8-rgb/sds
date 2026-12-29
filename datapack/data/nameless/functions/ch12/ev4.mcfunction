execute unless entity @e[type=armor_stand,tag=bz.m1hunt] run function nameless:ch12/ev_ok
execute if score #ev bz.var matches 4 if score #m10 bz.var matches 0 run function nameless:ch12/ev4_dist
execute if score #ev bz.var matches 4 if score #m20 bz.var matches 0 run title @a actionbar ["",{"text":"Get 60 blocks away  ","color":"gray"},{"score":{"name":"#left","objective":"bz.var"},"color":"red"},{"text":"s","color":"red"}]
execute if score #ev bz.var matches 4 if score #evT bz.var matches 800.. run function nameless:ch12/ev_ok
