scoreboard players set @s bz.mode 0
scoreboard players set @s bz.hm 1
tag @s add bz.look_target
scoreboard players set #look bz.var 0
execute as @a[limit=1] at @s run function nameless:util/look65
tag @s remove bz.look_target
execute if score #look bz.var matches 0 run function nameless:ch9/roam_gone
execute if score @s bz.life matches 1000.. run function nameless:ch9/roam_gone_blink
