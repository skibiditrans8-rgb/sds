scoreboard players set #high bz.var 0
scoreboard players set #drop bz.var 0
execute if block ~3 ~-1 ~0 #nameless:treeish if block ~3 ~-2 ~0 #nameless:treeish if block ~3 ~-3 ~0 #nameless:treeish run scoreboard players add #drop bz.var 1
execute if block ~-3 ~-1 ~0 #nameless:treeish if block ~-3 ~-2 ~0 #nameless:treeish if block ~-3 ~-3 ~0 #nameless:treeish run scoreboard players add #drop bz.var 1
execute if block ~0 ~-1 ~3 #nameless:treeish if block ~0 ~-2 ~3 #nameless:treeish if block ~0 ~-3 ~3 #nameless:treeish run scoreboard players add #drop bz.var 1
execute if block ~0 ~-1 ~-3 #nameless:treeish if block ~0 ~-2 ~-3 #nameless:treeish if block ~0 ~-3 ~-3 #nameless:treeish run scoreboard players add #drop bz.var 1
execute if score #drop bz.var matches 2.. run scoreboard players set #high bz.var 1
execute if block ~ ~-1 ~ #minecraft:leaves run scoreboard players set #high bz.var 1
execute if block ~ ~-1 ~ #minecraft:logs if score #drop bz.var matches 1.. run scoreboard players set #high bz.var 1
