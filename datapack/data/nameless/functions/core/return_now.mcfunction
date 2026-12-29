execute as @a run ride @s dismount
function nameless:core/restore_gamemode
execute if score #ki bz.var matches 0 run gamerule keepInventory false
effect clear @a minecraft:darkness
execute if entity @e[type=marker,tag=bz.return] run tp @a @e[type=marker,tag=bz.return,limit=1]
execute unless entity @e[type=marker,tag=bz.return] in minecraft:overworld run tp @a 0.5 200 0.5
effect give @a minecraft:slow_falling 15 0 true
effect give @a minecraft:resistance 10 4 true
effect give @a minecraft:blindness 2 0 true
execute at @e[type=marker,tag=bz.return,limit=1] run forceload remove ~ ~
kill @e[type=marker,tag=bz.return]
scoreboard players set #indim bz.var 0
