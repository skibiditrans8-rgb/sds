execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.siteM"]}
execute store result entity @e[type=marker,tag=bz.siteM,limit=1] Pos[0] double 1 run scoreboard players get #d2x bz.var
execute store result entity @e[type=marker,tag=bz.siteM,limit=1] Pos[2] double 1 run scoreboard players get #d2z bz.var
scoreboard players set #site bz.var 0
scoreboard players set #force bz.var 0
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~0 ~ ~0 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~8 ~ ~0 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~-8 ~ ~0 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~0 ~ ~8 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~0 ~ ~-8 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~12 ~ ~12 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~-12 ~ ~-12 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~12 ~ ~-12 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~-12 ~ ~12 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~20 ~ ~0 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~-20 ~ ~0 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~0 ~ ~20 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~0 ~ ~-20 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~24 ~ ~16 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~-24 ~ ~-16 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~16 ~ ~-24 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~-16 ~ ~24 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~32 ~ ~0 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~-32 ~ ~0 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~0 ~ ~32 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned ~0 ~ ~-32 positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 0 run scoreboard players set #force bz.var 1
execute if score #site bz.var matches 0 at @e[type=marker,tag=bz.siteM,limit=1] positioned over motion_blocking_no_leaves align xz positioned ~0.5 ~ ~0.5 run function nameless:ch12/probe
execute if score #site bz.var matches 1 at @e[type=marker,tag=bz.siteM,limit=1] run function nameless:ch12/build2
kill @e[type=marker,tag=bz.siteM]
