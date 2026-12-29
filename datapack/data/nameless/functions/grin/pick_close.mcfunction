execute if score #rng bz.var matches ..54 run scoreboard players set #gSt bz.var 2
execute if score #rng bz.var matches ..54 run scoreboard players set #gT bz.var 0
execute if score #rng bz.var matches 55..79 run scoreboard players set #gSt bz.var 6
execute if score #rng bz.var matches 55..79 run scoreboard players set #gT bz.var 0
execute if score #rng bz.var matches 80.. if score #gPh bz.var matches 1 run scoreboard players set #gSt bz.var 2
execute if score #rng bz.var matches 80.. if score #gPh bz.var matches 1 run scoreboard players set #gT bz.var 0
execute if score #rng bz.var matches 80.. if score #gPh bz.var matches 2.. run scoreboard players set #gSt bz.var 8
execute if score #rng bz.var matches 80.. if score #gPh bz.var matches 2.. run scoreboard players set #gT bz.var 0
