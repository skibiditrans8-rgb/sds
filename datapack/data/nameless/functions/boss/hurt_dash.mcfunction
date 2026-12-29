scoreboard players set #hitdmg bz.var 9
function nameless:boss/dmg
execute unless score #blk bz.var matches 1 run effect give @a[distance=..5] minecraft:slowness 2 2 true
execute at @a[distance=..5] run particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.2 16 force
execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~4 ~7
