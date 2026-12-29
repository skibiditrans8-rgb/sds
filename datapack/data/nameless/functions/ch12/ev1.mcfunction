execute if score #evT bz.var matches ..40 run scoreboard players set @a bz.sprint 0
execute if score #evT bz.var matches ..40 run scoreboard players set @a bz.jump 0
execute if score #evT bz.var matches 41..699 if entity @a[scores={bz.sprint=1..}] run function nameless:ch12/ev_fail
execute if score #ev bz.var matches 1 if score #evT bz.var matches 41..699 if entity @a[scores={bz.jump=1..}] run function nameless:ch12/ev_fail
execute if score #evT bz.var matches 80 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 0.6 0.8
execute if score #evT bz.var matches 180 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 0.7 0.8
execute if score #evT bz.var matches 280 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 0.8 0.8
execute if score #evT bz.var matches 370 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 0.9 0.8
execute if score #evT bz.var matches 460 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 1 0.8
execute if score #evT bz.var matches 540 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 1 0.8
execute if score #evT bz.var matches 610 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 1 0.8
execute if score #evT bz.var matches 660 as @a at @s run playsound minecraft:entity.warden.heartbeat hostile @s ~ ~ ~ 1 0.8
execute if score #evT bz.var matches 340 as @a at @s rotated ~ 0 positioned ^3 ^ ^-4 run playsound minecraft:block.sculk_sensor.clicking hostile @s ~ ~ ~ 1.5 0.5
execute if score #m20 bz.var matches 0 run title @a actionbar ["",{"text":"Stay quiet  ","color":"gray"},{"score":{"name":"#left","objective":"bz.var"},"color":"red"},{"text":"s","color":"red"}]
execute if score #ev bz.var matches 1 if score #evT bz.var matches 700.. run function nameless:ch12/ev_ok
