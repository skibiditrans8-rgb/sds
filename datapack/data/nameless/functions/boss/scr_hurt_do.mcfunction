scoreboard players set #bHit bz.var 1
execute if score #bPh bz.var matches 1 run scoreboard players set #hitdmg bz.var 7
execute if score #bPh bz.var matches 2 run scoreboard players set #hitdmg bz.var 8
execute if score #bPh bz.var matches 3 run scoreboard players set #hitdmg bz.var 9
function nameless:boss/dmg
effect give @a minecraft:slowness 2 2 true
effect give @a minecraft:darkness 3 0 true
execute as @a[limit=1] at @s run particle minecraft:sonic_boom ~ ~1.2 ~ 0 0 0 0 1 force
execute as @a[limit=1] at @s run tp @s ~ ~ ~ ~4 ~7
