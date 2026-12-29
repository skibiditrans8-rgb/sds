kill @e[type=armor_stand,tag=bz.angel]
execute as @a[limit=1] at @s as @e[type=marker,tag=bz.angelspot,distance=24..,sort=nearest,limit=1] at @s run function nameless:ch3/make_angel
execute unless entity @e[type=armor_stand,tag=bz.angel] as @a[limit=1] at @s as @e[type=marker,tag=bz.angelspot,sort=furthest,limit=1] at @s run function nameless:ch3/make_angel
