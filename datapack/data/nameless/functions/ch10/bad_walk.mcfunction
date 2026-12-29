scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.mode 1
scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.boss] bz.hm 0
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss,limit=1] at @s unless entity @a[distance=..2.4] facing entity @a[limit=1] feet rotated ~ 0 run function nameless:boss/fstep_w
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.boss,limit=1] at @s if entity @a[distance=..2.4] run function nameless:ch10/bad_grab
execute if score #bdT bz.var matches 260 at @a[limit=1] positioned ^ ^ ^-2.2 run tp @e[type=armor_stand,tag=bz.rb,tag=bz.boss,limit=1] ~ ~ ~
execute if score #bdT bz.var matches 261.. run function nameless:ch10/bad_grab
