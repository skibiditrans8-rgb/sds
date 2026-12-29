execute as @a[limit=1] run function nameless:boss/hit_read
data remove entity @s attack
execute if score #bSt bz.var matches 5 run function nameless:boss/hit_stunned
execute unless score #bSt bz.var matches 5 run function nameless:boss/hit_glance
scoreboard players set #bSince bz.var 0
