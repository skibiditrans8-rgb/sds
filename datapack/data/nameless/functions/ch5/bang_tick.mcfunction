scoreboard players add #bangT bz.var 1
tp @s ~ ~ ~ -90 0
execute if score #bangT bz.var matches 1..60 if score @s bz.anim matches 6 run function nameless:ch5/bang_hit
execute if score #bangT bz.var matches 1..60 if score @s bz.anim matches 7 as @a[limit=1] at @s run tp @s ~ ~ ~ ~-1.1 ~-0.6
execute if score #bangT bz.var matches 31 run setblock 31 66 79 minecraft:barrier
execute if score #bangT bz.var matches 31 run playsound nameless:world.bars_crack hostile @a 31.5 65.5 79.5 3 1
execute if score #bangT bz.var matches 31 run particle minecraft:block minecraft:iron_block 31.5 66 79.5 0.3 0.3 0.6 0.1 16
execute if score #bangT bz.var matches 55 run setblock 31 65 80 minecraft:barrier
execute if score #bangT bz.var matches 55 run playsound nameless:world.bars_crack hostile @a 31.5 65.5 79.5 3 0.85
execute if score #bangT bz.var matches 55 run particle minecraft:block minecraft:iron_block 31.5 65 80.5 0.3 0.4 0.4 0.1 16
execute if score #bangT bz.var matches 66 run scoreboard players set @s bz.mode 0
execute if score #bangT bz.var matches 66 run scoreboard players set @s bz.hm 1
execute if score #bangT bz.var matches 66 run playsound nameless:nameless.breath hostile @a 30.35 65.5 79.5 2 0.8
execute if score #bangT bz.var matches 92.. run function nameless:ch5/bang_leave
