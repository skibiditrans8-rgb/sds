scoreboard players set #hitdmg bz.var 7
function nameless:boss/dmg
execute unless score #blk bz.var matches 1 run effect give @a[distance=..4] minecraft:slowness 1 1 true
execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~4 ~7
