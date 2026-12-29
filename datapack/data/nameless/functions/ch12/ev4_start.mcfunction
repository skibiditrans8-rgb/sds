scoreboard players set #evLen bz.var 800
title @a times 5 50 15
title @a subtitle {"text":"Get 60 blocks away from here.","color":"gray","italic":true}
title @a title {"text":"RUN","color":"dark_red"}
execute store result score #sx bz.var run data get entity @a[limit=1] Pos[0]
execute store result score #sz bz.var run data get entity @a[limit=1] Pos[2]
execute as @a[limit=1] at @s run function nameless:fig/find_m1back
execute unless entity @e[type=armor_stand,tag=bz.m1hunt] as @a[limit=1] at @s run function nameless:fig/find_m1sur
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.m1hunt] at @s run function nameless:m1/h_charge
