scoreboard players set #found bz.var 1
fill ~-3 ~ ~-3 ~3 ~4 ~3 minecraft:air
fill ~-3 ~-3 ~-3 ~3 ~-2 ~3 minecraft:dirt replace minecraft:air
fill ~-3 ~-3 ~-3 ~3 ~-2 ~3 minecraft:dirt replace minecraft:water
fill ~-3 ~-1 ~-3 ~3 ~-1 ~3 minecraft:podzol
fill ~-1 ~ ~ ~-1 ~2 ~ minecraft:stripped_dark_oak_log
fill ~1 ~ ~ ~1 ~2 ~ minecraft:stripped_dark_oak_log
fill ~-1 ~2 ~ ~1 ~2 ~ minecraft:stripped_dark_oak_log[axis=x]
setblock ~ ~ ~ minecraft:dark_oak_door[half=lower,facing=south]
setblock ~ ~1 ~ minecraft:dark_oak_door[half=upper,facing=south]
setblock ~-1 ~3 ~ minecraft:soul_lantern
setblock ~1 ~3 ~ minecraft:soul_lantern
summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.door_ent","bz.door","bz.goal"]}
forceload add ~ ~
