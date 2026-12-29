execute unless entity @a[predicate=nameless:in_collapse] run function nameless:ch5/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch5/respawn
function nameless:ch5/drips
scoreboard players add #chaseT bz.var 1
execute unless entity @e[type=marker,tag=bz.rt] run function nameless:ch5/route_make
execute if score #chaseT bz.var matches 45 run function nameless:ch5/spawn_chaser
execute if score #chaseT bz.var matches 46.. unless entity @e[type=armor_stand,tag=bz.chaser] run function nameless:ch5/spawn_chaser
execute in nameless:collapse if entity @a[x=33,y=63,z=77,dx=3,dy=3,dz=4] run function nameless:ch5/escaped
