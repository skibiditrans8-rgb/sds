scoreboard players add @s bz.life 1
execute facing entity @a[limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
tag @s add bz.look_target
scoreboard players set #look bz.var 0
scoreboard players set #los bz.var 0
execute as @a[limit=1] at @s run function nameless:util/look20
execute if score #look bz.var matches 1 as @a[limit=1] at @s run function nameless:util/los
execute if score #look bz.var matches 1 if score #los bz.var matches 1 run scoreboard players add #wseen bz.var 1
tag @s remove bz.look_target
execute if score #wseen bz.var matches 16.. run tag @s add bz.noticed
execute if entity @a[distance=..9] run tag @s add bz.noticed
execute if score @s bz.wp matches 0 if score @s bz.id matches ..1 if entity @s[tag=bz.noticed] run function nameless:fig/watcher_seen
execute if score @s bz.wp matches 0 if score @s bz.id matches 2.. if entity @s[tag=bz.noticed] run function nameless:fig/w_start
execute if score @s bz.wp matches 0 if score @s bz.id matches 2.. if score @s bz.life matches 120.. run function nameless:fig/w_start
execute if score @s bz.wp matches 1 run function nameless:fig/w_act
execute if score @s bz.wp matches 0 if entity @s[tag=!bz.noticed] if score @s bz.life matches 240 run playsound nameless:nameless.breath hostile @a ~ ~1.6 ~ 2.0 0.7
execute if score @s bz.wp matches 0 if entity @s[tag=!bz.noticed] if score @s bz.life matches 600.. run function nameless:rig/remove
