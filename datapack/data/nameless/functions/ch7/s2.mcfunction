execute unless entity @a[predicate=nameless:in_house] run function nameless:ch7/respawn
execute store result score #py bz.var run data get entity @a[limit=1] Pos[1] 1
execute if score #py bz.var matches ..58 run function nameless:ch7/respawn
function nameless:fx/keep_dark
execute in nameless:house as @a[x=5,y=63,z=24,dx=5,dy=3,dz=2] run function nameless:ch7/seam
scoreboard players add #hb bz.var 1
execute if score #hb bz.var matches 100.. run function nameless:ch7/beat
execute if score #loop bz.var matches 1 if score #ev bz.var matches 0 in nameless:house if entity @a[x=0,y=63,z=6,dx=2,dy=3,dz=2] run function nameless:ch7/ev1
execute if score #loop bz.var matches 2 if score #ev bz.var matches 0 in nameless:house if entity @a[x=0,y=63,z=11,dx=2,dy=3,dz=2] run function nameless:ch7/ev2
execute if score #loop bz.var matches 4 if score #gone bz.var matches 1 if score #bs bz.var matches 0 in nameless:house if entity @a[x=0,y=63,z=13,dx=2,dy=3,dz=9,y_rotation=140..180] run function nameless:ch7/turned
execute if score #loop bz.var matches 4 if score #gone bz.var matches 1 if score #bs bz.var matches 0 in nameless:house if entity @a[x=0,y=63,z=13,dx=2,dy=3,dz=9,y_rotation=-180..-140] run function nameless:ch7/turned
execute if score #t bz.state matches 2400.. run function nameless:ch7/remind
