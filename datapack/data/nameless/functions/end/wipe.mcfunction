function nameless:admin/reset_quiet
scoreboard players set #pending bz.var 0
scoreboard players set #tshow bz.var 0
nameless fx @a restore
nameless newgame @a
weather clear
effect give @a minecraft:instant_health 1 4 true
effect give @a minecraft:saturation 1 10 true
effect give @a minecraft:resistance 8 4 true
