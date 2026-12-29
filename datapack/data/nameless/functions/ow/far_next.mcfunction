execute if score #sK bz.var matches 0 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~0 0 positioned ^ ^ ^260 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 1 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~90 0 positioned ^ ^ ^260 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 2 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~180 0 positioned ^ ^ ^260 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 3 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~270 0 positioned ^ ^ ^260 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 4 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~45 0 positioned ^ ^ ^260 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 5 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~135 0 positioned ^ ^ ^260 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 6 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~225 0 positioned ^ ^ ^260 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 7 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~315 0 positioned ^ ^ ^260 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 8 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~0 0 positioned ^ ^ ^300 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 9 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~90 0 positioned ^ ^ ^300 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 10 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~180 0 positioned ^ ^ ^300 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 11 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~270 0 positioned ^ ^ ^300 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 12 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~45 0 positioned ^ ^ ^300 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 13 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~135 0 positioned ^ ^ ^300 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 14 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~225 0 positioned ^ ^ ^300 run forceload remove ~-16 ~-16 ~16 ~16
execute if score #sK bz.var matches 15 at @e[type=marker,tag=bz.sorigin,limit=1] rotated ~315 0 positioned ^ ^ ^300 run forceload remove ~-16 ~-16 ~16 ~16
scoreboard players add #sK bz.var 1
scoreboard players set #sStage bz.var 0
scoreboard players set #sT bz.var 0
execute if score #sK bz.var matches 16.. run function nameless:ow/far_fallback
