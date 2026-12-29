scoreboard players add #bedDone bz.var 1
execute if score #bedDone bz.var matches 14 as @a[limit=1] at @s rotated ~ 0 run function nameless:fx/bed_make
execute if score #bedDone bz.var matches 15 as @e[type=armor_stand,tag=bz.bedfig,tag=bz.rb] at @s run tp @s ~ ~ ~ facing entity @a[limit=1] feet
execute if score #bedDone bz.var matches 16 as @a[limit=1] at @s if entity @e[type=armor_stand,tag=bz.bedfig,distance=..8] run tp @s ~ ~ ~ facing entity @e[type=armor_stand,tag=bz.bedfig,limit=1,sort=nearest] eyes
execute if score #bedDone bz.var matches 34 run function nameless:fx/js/lunge
execute if score #bedDone bz.var matches 34 run kill @e[type=armor_stand,tag=bz.bedfig]
execute if score #bedDone bz.var matches 60.. run scoreboard players set #bedDone bz.var 99
