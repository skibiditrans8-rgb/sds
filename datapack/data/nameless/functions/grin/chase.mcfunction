execute at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #gPh bz.var matches 1 run scoreboard players set @s bz.mode 1
execute if score #gPh bz.var matches 1 run scoreboard players set @s bz.hm 4
execute if score #gPh bz.var matches 2.. run scoreboard players set @s bz.mode 2
execute if score #gPh bz.var matches 2.. run scoreboard players set @s bz.hm 4
execute at @s unless entity @a[distance=..2.6] if score #gPh bz.var matches 1 run function nameless:rig/gstep_hunt
execute at @s unless entity @a[distance=..2.6] if score #gPh bz.var matches 2 run function nameless:rig/gstep_chase
execute at @s unless entity @a[distance=..2.6] if score #gPh bz.var matches 3 run function nameless:rig/gstep_rage
execute at @s if entity @a[distance=..2.6] run scoreboard players set @s bz.mode 0
execute if score #gCd bz.var matches 1.. run scoreboard players remove #gCd bz.var 1
execute if score #gCd bz.var matches 0 at @s run function nameless:grin/pick
