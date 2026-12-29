fill ~-4 ~ ~-4 ~4 ~7 ~4 minecraft:air
fill ~-3 ~-3 ~-3 ~3 ~-2 ~3 minecraft:dirt replace minecraft:air
fill ~-3 ~-3 ~-3 ~3 ~-1 ~3 minecraft:dirt replace minecraft:water
fill ~-3 ~-3 ~-3 ~3 ~-1 ~3 minecraft:dirt replace minecraft:lava
fill ~-5 ~-9 ~-2 ~5 ~-4 ~10 minecraft:deepslate_tiles
fill ~-4 ~-8 ~-1 ~4 ~-5 ~9 minecraft:air
fill ~-1 ~-9 ~3 ~1 ~-9 ~5 minecraft:black_concrete
setblock ~ ~-9 ~4 minecraft:magenta_concrete
setblock ~-1 ~-9 ~3 minecraft:magenta_concrete
setblock ~1 ~-9 ~5 minecraft:magenta_concrete
setblock ~-1 ~-9 ~5 minecraft:magenta_concrete
setblock ~1 ~-9 ~3 minecraft:magenta_concrete
setblock ~-4 ~-6 ~2 minecraft:cracked_deepslate_tiles
setblock ~5 ~-6 ~4 minecraft:magenta_concrete
setblock ~-5 ~-7 ~8 minecraft:magenta_concrete
setblock ~3 ~-4 ~7 minecraft:black_concrete
fill ~-4 ~-8 ~1 ~-4 ~-6 ~1 minecraft:iron_block
fill ~-4 ~-8 ~3 ~-4 ~-6 ~3 minecraft:iron_block
fill ~4 ~-8 ~1 ~4 ~-6 ~1 minecraft:iron_block
fill ~4 ~-8 ~3 ~4 ~-6 ~3 minecraft:iron_block
setblock ~-4 ~-7 ~1 minecraft:observer[facing=east]
setblock ~-4 ~-7 ~3 minecraft:observer[facing=east]
setblock ~4 ~-7 ~1 minecraft:observer[facing=west]
setblock ~4 ~-7 ~3 minecraft:observer[facing=west]
setblock ~-4 ~-8 ~2 minecraft:chiseled_deepslate
setblock ~4 ~-8 ~2 minecraft:chiseled_deepslate
setblock ~-3 ~-7 ~1 minecraft:polished_blackstone_button[face=wall,facing=east]
setblock ~3 ~-6 ~3 minecraft:polished_blackstone_button[face=wall,facing=west]
fill ~-2 ~-8 ~8 ~2 ~-8 ~8 minecraft:polished_blackstone_slab[type=top]
fill ~-1 ~-7 ~9 ~1 ~-6 ~9 minecraft:black_concrete
setblock ~ ~-6 ~8 minecraft:oak_wall_sign[facing=north]{front_text:{messages:['{"text":"> LANTERN"}','{"text":"disc 2 of 3"}','{"text":"admin:discOpen"}','{"text":"_"}'],color:"lime",has_glowing_text:1b},is_waxed:1b}
setblock ~ ~-8 ~7 minecraft:dark_oak_stairs[facing=north]
setblock ~2 ~-7 ~8 minecraft:candle[lit=true,candles=3]
setblock ~-2 ~-5 ~2 minecraft:soul_lantern[hanging=true]
setblock ~2 ~-5 ~6 minecraft:soul_lantern[hanging=true]
setblock ~-4 ~-5 ~9 minecraft:cobweb
setblock ~4 ~-5 ~-1 minecraft:cobweb
setblock ~4 ~-8 ~9 minecraft:cobweb
setblock ~1 ~-8 ~4 minecraft:redstone_wire
setblock ~2 ~-8 ~5 minecraft:redstone_wire
setblock ~-1 ~-8 ~1 minecraft:redstone_wire
setblock ~-4 ~-7 ~5 minecraft:oak_wall_sign[facing=east]{front_text:{messages:['{"text":"IT RAN AFTER"}','{"text":"ME. the knife."}','{"text":"raise the"}','{"text":"SHIELD"}'],color:"red",has_glowing_text:0b},is_waxed:1b}
setblock ~4 ~-7 ~5 minecraft:oak_wall_sign[facing=west]{front_text:{messages:['{"text":"i ran this far"}','{"text":"and no further"}','{"text":""}','{"text":"- E."}'],color:"white",has_glowing_text:0b},is_waxed:1b}
fill ~2 ~-8 ~0 ~2 ~-6 ~0 minecraft:iron_bars
setblock ~3 ~-5 ~8 minecraft:chain
setblock ~3 ~-6 ~8 minecraft:chain
setblock ~-2 ~-8 ~5 minecraft:redstone_wire
setblock ~-3 ~-8 ~4 minecraft:redstone_wire
setblock ~3 ~-8 ~6 minecraft:anvil
setblock ~2 ~-8 ~6 minecraft:lectern[facing=north,has_book=true]{Book:{id:"minecraft:written_book",Count:1b,tag:{title:"Diary II",author:"Eli",pages:['{"text":"DAY 17\\n\\nIt ran after me with a knife. It moves like me. It swings like me.\\n\\nThe shield works."}','{"text":"When it hit me I saw my own hand.\\n\\nIt is made of what I lost: my face, my name, my skin."}']}}}
fill ~-2 ~-1 ~-2 ~2 ~-1 ~2 minecraft:polished_deepslate
fill ~-2 ~ ~-2 ~2 ~3 ~2 minecraft:stone_bricks
fill ~-1 ~ ~-1 ~1 ~2 ~1 minecraft:air
setblock ~-2 ~1 ~ minecraft:cracked_stone_bricks
setblock ~2 ~2 ~1 minecraft:mossy_stone_bricks
setblock ~1 ~ ~2 minecraft:mossy_stone_bricks
fill ~-2 ~4 ~-2 ~2 ~4 ~2 minecraft:stone_brick_slab
fill ~ ~ ~2 ~ ~1 ~2 minecraft:air
setblock ~ ~2 ~3 minecraft:oak_wall_sign[facing=south]{front_text:{messages:['{"text":""}','{"text":"ELI"}','{"text":"disc 2"}','{"text":""}'],color:"black",has_glowing_text:0b},is_waxed:1b}
setblock ~-1 ~2 ~ minecraft:soul_lantern[hanging=true]
setblock ~1 ~ ~1 minecraft:cobweb
fill ~-1 ~-3 ~-2 ~1 ~-2 ~ minecraft:stone_bricks
fill ~ ~-8 ~-1 ~ ~-1 ~-1 minecraft:ladder[facing=south]
execute if block ~ ~-1 ~ minecraft:polished_deepslate run function nameless:ch12/placed2
