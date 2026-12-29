execute as @a run ride @s dismount
execute unless score #indim bz.var matches 1 run function nameless:core/save_state
scoreboard players set #indim bz.var 1
gamerule keepInventory true
gamemode adventure @a
effect give @a minecraft:saturation 2 10 true
effect give @a minecraft:blindness 3 0 true
