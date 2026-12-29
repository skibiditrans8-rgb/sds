scoreboard players set @s bz.mode 4
scoreboard players set @s bz.hm 3
playsound nameless:boss.hit hostile @a ~ ~ ~ 3.0 0.5
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 2.0 0.6
particle minecraft:explosion ~ ~0.3 ~ 1.5 0.1 1.5 0 8 force
particle minecraft:large_smoke ~ ~0.2 ~ 1.8 0.1 1.8 0.05 40 force
particle minecraft:soul_fire_flame ~ ~0.2 ~ 1.5 0.1 1.5 0.1 30 force
scoreboard players set #bHit bz.var 0
execute if entity @a[distance=..1.9] run scoreboard players set #bHit bz.var 1
execute if entity @a[distance=..3.8,nbt={OnGround:1b}] run scoreboard players set #bHit bz.var 1
execute if score #bHit bz.var matches 1 run function nameless:boss/hurt_slam
