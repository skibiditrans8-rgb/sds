data remove entity @e[type=interaction,tag=bz.m1box,limit=1] attack
playsound minecraft:entity.player.attack.strong player @a ~ ~ ~ 1 0.8
playsound minecraft:entity.enderman.hurt hostile @a ~ ~ ~ 1.4 0.55
particle minecraft:block minecraft:magenta_concrete ~ ~1.2 ~ 0.25 0.6 0.25 0 12 force
particle minecraft:block minecraft:black_concrete ~ ~1.2 ~ 0.25 0.6 0.25 0 12 force
execute if block ^ ^0.5 ^-0.9 #nameless:passable if block ^ ^1.5 ^-0.9 #nameless:passable run tp @s ^ ^ ^-0.7
scoreboard players add @s bz.m1h 1
scoreboard players set @s bz.cd 10
execute if score @s bz.m1 matches 0 run function nameless:m1/h_charge
execute if score @s bz.m1 matches 4..5 run function nameless:m1/h_charge
execute if score @s bz.m1h matches 5.. at @s run function nameless:m1/vanish
