particle minecraft:block minecraft:magenta_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 45 force
particle minecraft:block minecraft:black_concrete ~ ~1.1 ~ 0.25 0.6 0.25 0 45 force
playsound nameless:glitch.burst hostile @a ~ ~ ~ 1.6 1.2
playsound minecraft:entity.enderman.death hostile @a ~ ~ ~ 1 0.6
nameless fx @a[distance=..24] glitch 12
kill @e[type=interaction,tag=bz.m1box]
function nameless:rig/remove
