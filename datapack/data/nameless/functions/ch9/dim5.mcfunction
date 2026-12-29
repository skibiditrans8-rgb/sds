execute at @e[type=marker,tag=bz.sg5] run playsound minecraft:block.lantern.break block @a ~ ~1 ~ 1.4 0.6
execute at @e[type=marker,tag=bz.sg5] run particle minecraft:smoke ~ ~1.3 ~ 0.15 0.25 0.15 0.02 18 force
execute at @e[type=marker,tag=bz.sg5] run setblock ~ ~1 ~ minecraft:air
kill @e[type=marker,tag=bz.sg5]
tellraw @a {"text":"Somewhere in the Archive, lanterns go out.","color":"gray","italic":true}
