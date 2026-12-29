execute if score #bdT bz.var matches 30 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"Thank you.","color":"dark_red","italic":true}]
execute if score #bdT bz.var matches 56 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 17
execute if score #bdT bz.var matches 56 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 14
execute if score #bdT bz.var matches 56 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.stun hostile @a ~ ~ ~ 1.4 0.55
execute if score #bdT bz.var matches 56 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:large_smoke ~ ~0.3 ~ 0.8 0.1 0.8 0.02 20 force
execute if score #bdT bz.var matches 65 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 20
execute if score #bdT bz.var matches 65 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 24
execute if score #bdT bz.var matches 74 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 0
execute if score #bdT bz.var matches 74 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 0
execute if score #bdT bz.var matches 74 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.hit hostile @a ~ ~ ~ 2.0 0.5
execute if score #bdT bz.var matches 74 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run particle minecraft:explosion ~ ~0.2 ~ 0.8 0.1 0.8 0 3 force
execute if score #bdT bz.var matches 96 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"Now it is MY name.","color":"dark_red","italic":true}]
execute if score #bdT bz.var matches 96 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 12
execute if score #bdT bz.var matches 96 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 3
execute if score #bdT bz.var matches 96 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss] at @s run playsound nameless:boss.roar hostile @a ~ ~ ~ 3.0 0.8
execute if score #bdT bz.var matches 96 run effect give @a minecraft:darkness 4 0 true
execute if score #bdT bz.var matches 96 run execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~1.5 ~0.8
execute if score #bdT bz.var matches 99 run execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~-1.8 ~-0.6
execute if score #bdT bz.var matches 102 run execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~1.2 ~0.5
execute if score #bdT bz.var matches 105 run execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~-0.9 ~-0.3
execute if score #bdT bz.var matches 130 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 1
execute if score #bdT bz.var matches 130 run scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 0
execute if score #bdT bz.var matches 130 run scoreboard players set #bdP bz.var 1
execute if score #bdT bz.var matches 130 run scoreboard players set #bdT bz.var 0
