scoreboard players set #stpd bz.var 0
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_grass run function nameless:rig/stp_r_grass
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_moss run function nameless:rig/stp_r_moss
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_dirt run function nameless:rig/stp_r_dirt
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_gravel run function nameless:rig/stp_r_gravel
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_rooted run function nameless:rig/stp_r_rooted
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_mud run function nameless:rig/stp_r_mud
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_sand run function nameless:rig/stp_r_sand
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_soulsand run function nameless:rig/stp_r_soulsand
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_snow run function nameless:rig/stp_r_snow
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_wood run function nameless:rig/stp_r_wood
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_wool run function nameless:rig/stp_r_wool
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_deepslate run function nameless:rig/stp_r_deepslate
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_dsbricks run function nameless:rig/stp_r_dsbricks
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_dstiles run function nameless:rig/stp_r_dstiles
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_tuff run function nameless:rig/stp_r_tuff
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_metal run function nameless:rig/stp_r_metal
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_glass run function nameless:rig/stp_r_glass
execute if score #stpd bz.var matches 0 if block ~ ~-0.1 ~ #nameless:st_bone run function nameless:rig/stp_r_bone
execute if score #stpd bz.var matches 0 run function nameless:rig/stp_r_stone
playsound nameless:monster.run_step hostile @a ~ ~ ~ 2.0 1
