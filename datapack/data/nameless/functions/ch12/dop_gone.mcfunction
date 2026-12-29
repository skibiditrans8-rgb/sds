particle minecraft:block minecraft:black_concrete ~ ~1 ~ 0.25 0.7 0.25 0 40 force
particle minecraft:squid_ink ~ ~1.5 ~ 0.2 0.3 0.2 0.02 12 force
execute as @a at @s run playsound minecraft:entity.enderman.teleport hostile @s ~ ~ ~ 0.5 0.4
kill @s
