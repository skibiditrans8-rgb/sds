execute as @a at @s run particle minecraft:falling_obsidian_tear ~ ~2.7 ~ 1.1 0.2 1.1 0 45 force
execute as @a at @s run particle minecraft:squid_ink ~ ~3 ~ 0.7 0.1 0.7 0.01 8 force
execute as @a at @s run playsound minecraft:block.pointed_dripstone.drip_water hostile @s ~ ~2 ~ 1 0.5
schedule function nameless:ch12/ink2 12t
