scoreboard players set @s bz.mode 4
scoreboard players set @s bz.hm 25
playsound nameless:boss.hit hostile @a ~ ~ ~ 3.0 0.45
execute at @e[type=marker,tag=bz.smk] run playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1.6 0.7
execute at @e[type=marker,tag=bz.smk] run particle minecraft:explosion ~ ~0.5 ~ 0.3 0.2 0.3 0 3 force
execute at @e[type=marker,tag=bz.smk] run particle minecraft:large_smoke ~ ~0.5 ~ 0.4 0.3 0.4 0.04 30 force
execute at @e[type=marker,tag=bz.smk] run particle minecraft:soul ~ ~0.6 ~ 0.3 0.4 0.3 0.05 20 force
execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~-1.8 ~0.9
execute if score #bTgt bz.var matches 1 run setblock -9 64 -3 minecraft:air
execute if score #bTgt bz.var matches 1 run kill @e[type=interaction,tag=bz.i_braz1]
execute if score #bTgt bz.var matches 1 run scoreboard players set #brD1 bz.var 1
execute if score #bTgt bz.var matches 1 run scoreboard players set #br1 bz.var 0
execute if score #bTgt bz.var matches 2 run setblock -5 64 -8 minecraft:air
execute if score #bTgt bz.var matches 2 run kill @e[type=interaction,tag=bz.i_braz2]
execute if score #bTgt bz.var matches 2 run scoreboard players set #brD2 bz.var 1
execute if score #bTgt bz.var matches 2 run scoreboard players set #br2 bz.var 0
execute if score #bTgt bz.var matches 3 run setblock 5 64 -8 minecraft:air
execute if score #bTgt bz.var matches 3 run kill @e[type=interaction,tag=bz.i_braz3]
execute if score #bTgt bz.var matches 3 run scoreboard players set #brD3 bz.var 1
execute if score #bTgt bz.var matches 3 run scoreboard players set #br3 bz.var 0
execute if score #bTgt bz.var matches 4 run setblock 9 64 -3 minecraft:air
execute if score #bTgt bz.var matches 4 run kill @e[type=interaction,tag=bz.i_braz4]
execute if score #bTgt bz.var matches 4 run scoreboard players set #brD4 bz.var 1
execute if score #bTgt bz.var matches 4 run scoreboard players set #br4 bz.var 0
execute if score #bSm bz.var matches 1 run tellraw @a {"text":"A brazier is smashed. Three lights left.","color":"gray","italic":true}
execute if score #bSm bz.var matches 2 run tellraw @a {"text":"Another one is gone. Two lights left.","color":"gray","italic":true}
execute if score #bSm bz.var matches 3 run tellraw @a {"text":"Only one light is left. Keep it alive.","color":"red","italic":true}
execute if entity @a[distance=..3.6] run function nameless:boss/hurt_swipe
