scoreboard players set #found bz.var 1
fill ~-4 ~ ~-4 ~4 ~5 ~4 minecraft:air
fill ~-4 ~-4 ~-4 ~4 ~-2 ~4 minecraft:dirt replace minecraft:air
fill ~-4 ~-4 ~-4 ~4 ~-2 ~4 minecraft:dirt replace minecraft:water
fill ~-4 ~-1 ~-4 ~4 ~-1 ~4 minecraft:coarse_dirt
setblock ~ ~-1 ~ minecraft:hay_block
setblock ~ ~ ~ minecraft:campfire[lit=true,signal_fire=true]
fill ~-2 ~ ~-4 ~-2 ~ ~-2 minecraft:brown_wool
fill ~2 ~ ~-4 ~2 ~ ~-2 minecraft:brown_wool
fill ~-1 ~1 ~-4 ~-1 ~1 ~-2 minecraft:brown_wool
fill ~1 ~1 ~-4 ~1 ~1 ~-2 minecraft:brown_wool
fill ~ ~2 ~-4 ~ ~2 ~-2 minecraft:brown_wool
fill ~-1 ~ ~-4 ~1 ~ ~-4 minecraft:brown_wool
setblock ~-1 ~ ~-3 minecraft:red_carpet
setblock ~3 ~ ~1 minecraft:barrel[facing=up]
setblock ~-2 ~ ~3 minecraft:oak_log[axis=x]
setblock ~-1 ~ ~3 minecraft:oak_log[axis=x]
setblock ~-3 ~ ~ minecraft:lectern[facing=east]
setblock ~3 ~ ~-2 minecraft:oak_fence
setblock ~3 ~1 ~-2 minecraft:lantern
summon minecraft:item_display ~-3 ~1.45 ~ {Tags:["bz.ent","bz.camp_ent"],item:{id:"minecraft:knowledge_book",Count:1b,tag:{CustomModelData:3}},item_display:"fixed",billboard:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,-0.0f,0f,1.0f],scale:[0.55f,0.55f,0.55f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction ~-3 ~1.0 ~ {Tags:["bz.ent","bz.click","bz.camp_ent","bz.i_camp_page"],width:0.95f,height:0.8f,response:1b}
summon minecraft:item_display ~2 ~0.5 ~2 {Tags:["bz.ent","bz.camp_ent"],item:{id:"minecraft:knowledge_book",Count:1b,tag:{CustomModelData:5}},item_display:"fixed",billboard:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,-0.30071f,0f,0.95372f],scale:[1.0f,1.0f,1.0f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction ~2 ~ ~2 {Tags:["bz.ent","bz.click","bz.camp_ent","bz.i_camp_lantern"],width:0.9f,height:0.6f,response:1b}
summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.camp_ent","bz.camp","bz.goal"]}
forceload add ~ ~
