execute store result score #px bz.var run data get entity @s Pos[0]
execute store result score #pz bz.var run data get entity @s Pos[2]
execute if score #got1 bz.var matches 0 run function nameless:ch12/near1
execute if score #got2 bz.var matches 0 run function nameless:ch12/near2
execute if score #got3 bz.var matches 0 run function nameless:ch12/near3
