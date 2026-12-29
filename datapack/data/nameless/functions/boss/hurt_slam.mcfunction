scoreboard players set #hitdmg bz.var 10
function nameless:boss/dmg
execute unless score #blk bz.var matches 1 run effect give @a[distance=..6] minecraft:slowness 2 2 true
execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~4 ~7
