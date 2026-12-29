execute if score #shm bz.var matches 1 run item replace entity @s weapon.mainhand with minecraft:air
execute if score #shm bz.var matches 0 run item replace entity @s weapon.offhand with minecraft:air
playsound minecraft:item.shield.break player @a ~ ~ ~ 2 0.8
particle minecraft:item minecraft:shield ~ ~1.2 ~ 0.2 0.2 0.2 0.1 30 force
