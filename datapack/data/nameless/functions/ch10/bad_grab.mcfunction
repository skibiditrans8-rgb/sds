scoreboard players set #bdP bz.var 2
scoreboard players set #bdT bz.var 0
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss,limit=1] at @s facing entity @a[limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 3
scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 0
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss,limit=1] at @s as @a[limit=1] run tp @s ^ ^0.0 ^2.2 ~180 -23.1
effect clear @a minecraft:darkness
effect clear @a minecraft:blindness
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run setblock ^ ^1 ^ minecraft:light[level=12] keep
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run setblock ^1 ^2 ^1 minecraft:light[level=12] keep
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run setblock ^-1 ^2 ^1 minecraft:light[level=12] keep
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run setblock ^ ^3 ^1 minecraft:light[level=12] keep
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:nameless.growl hostile @a ~ ~ ~ 2.2 0.55
effect give @a minecraft:resistance 40 4 true
