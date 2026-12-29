scoreboard players set #stpd bz.var 0
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_grass run function nameless:rig/stp_w_grass
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_moss run function nameless:rig/stp_w_moss
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_dirt run function nameless:rig/stp_w_dirt
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_gravel run function nameless:rig/stp_w_gravel
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_rooted run function nameless:rig/stp_w_rooted
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_mud run function nameless:rig/stp_w_mud
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_sand run function nameless:rig/stp_w_sand
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_soulsand run function nameless:rig/stp_w_soulsand
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_snow run function nameless:rig/stp_w_snow
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_wood run function nameless:rig/stp_w_wood
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_wool run function nameless:rig/stp_w_wool
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_deepslate run function nameless:rig/stp_w_deepslate
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_dsbricks run function nameless:rig/stp_w_dsbricks
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_dstiles run function nameless:rig/stp_w_dstiles
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_tuff run function nameless:rig/stp_w_tuff
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_metal run function nameless:rig/stp_w_metal
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_glass run function nameless:rig/stp_w_glass
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_bone run function nameless:rig/stp_w_bone
execute if score #stpd bz.var matches 0 run function nameless:rig/stp_w_stone
playsound nameless:monster.step hostile @a ~ ~ ~ 0.9 1
