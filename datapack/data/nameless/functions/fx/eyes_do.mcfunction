scoreboard players add @s bz.life 1
tp @s ~ ~ ~ facing entity @a[limit=1] eyes
tag @s add bz.look_target
scoreboard players set #look bz.var 0
execute as @a[limit=1] at @s run function nameless:util/look20
tag @s remove bz.look_target
execute if score #look bz.var matches 1 run scoreboard players add @s bz.id 1
execute if entity @s[tag=!bz.gone] if score @s bz.id matches 14.. run tag @s add bz.gone
execute if entity @s[tag=!bz.gone] if entity @a[distance=..9] run tag @s add bz.gone
execute if entity @s[tag=!bz.gone] if score @s bz.life matches 100.. run tag @s add bz.gone
execute if entity @s[tag=bz.gone] run playsound nameless:nameless.whisper hostile @a ~ ~ ~ 0.7 0.9
execute if entity @s[tag=bz.gone] run kill @s
