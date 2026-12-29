execute store result score #mx bz.var run data get entity @s Pos[0] 1
execute store result score #mz bz.var run data get entity @s Pos[2] 1
execute store result score #px bz.var run data get entity @a[limit=1] Pos[0] 1
execute store result score #pz bz.var run data get entity @a[limit=1] Pos[2] 1
scoreboard players operation #dx bz.var = #mx bz.var
scoreboard players operation #dx bz.var -= #px bz.var
scoreboard players operation #dz bz.var = #mz bz.var
scoreboard players operation #dz bz.var -= #pz bz.var
scoreboard players set #m1 bz.var -1
scoreboard players operation #ax bz.var = #dx bz.var
execute if score #ax bz.var matches ..-1 run scoreboard players operation #ax bz.var *= #m1 bz.var
scoreboard players operation #az bz.var = #dz bz.var
execute if score #az bz.var matches ..-1 run scoreboard players operation #az bz.var *= #m1 bz.var
scoreboard players operation #ax2 bz.var = #ax bz.var
scoreboard players operation #ax2 bz.var += #ax bz.var
scoreboard players operation #az2 bz.var = #az bz.var
scoreboard players operation #az2 bz.var += #az bz.var
execute if score #ax bz.var > #az2 bz.var if score #dx bz.var matches 1.. run scoreboard players set #dir bz.var 1
execute if score #ax bz.var > #az2 bz.var if score #dx bz.var matches ..0 run scoreboard players set #dir bz.var 2
execute if score #az bz.var > #ax2 bz.var if score #dz bz.var matches 1.. run scoreboard players set #dir bz.var 3
execute if score #az bz.var > #ax2 bz.var if score #dz bz.var matches ..0 run scoreboard players set #dir bz.var 4
execute unless score #ax bz.var > #az2 bz.var unless score #az bz.var > #ax2 bz.var if score #dx bz.var matches 1.. if score #dz bz.var matches 1.. run scoreboard players set #dir bz.var 5
execute unless score #ax bz.var > #az2 bz.var unless score #az bz.var > #ax2 bz.var if score #dx bz.var matches 1.. if score #dz bz.var matches ..0 run scoreboard players set #dir bz.var 6
execute unless score #ax bz.var > #az2 bz.var unless score #az bz.var > #ax2 bz.var if score #dx bz.var matches ..0 if score #dz bz.var matches 1.. run scoreboard players set #dir bz.var 7
execute unless score #ax bz.var > #az2 bz.var unless score #az bz.var > #ax2 bz.var if score #dx bz.var matches ..0 if score #dz bz.var matches ..0 run scoreboard players set #dir bz.var 8
