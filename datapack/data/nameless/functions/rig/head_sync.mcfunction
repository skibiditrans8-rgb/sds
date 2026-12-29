execute if score #hm bz.var matches 0..5 positioned ~ ~1.9 ~ facing entity @a[limit=1,sort=nearest] eyes positioned ~ ~-1.9 ~ run tp @s ~ ~ ~ ~ ~
execute if score #hm bz.var matches 6.. run tp @s ~ ~ ~ ~ 0
scoreboard players set #hp bz.var 0
execute if score #hm bz.var matches 0..5 store result score #hp bz.var run data get entity @s Rotation[1]
execute if score #hp bz.var matches 46.. run scoreboard players set #hp bz.var 45
execute if score #hp bz.var matches ..-41 run scoreboard players set #hp bz.var -40
data modify entity @s Pose.Head set value [0.0f,0.0f,0.0f]
execute store result entity @s Pose.Head[0] float 1 run scoreboard players get #hp bz.var
execute unless score @s bz.shown = #hwant bz.var run function nameless:rig/apply_head
