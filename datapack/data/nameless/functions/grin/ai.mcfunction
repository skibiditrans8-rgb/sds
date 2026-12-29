scoreboard players add #gT bz.var 1
scoreboard players operation #gs bz.var = #gSt bz.var
execute if score #gs bz.var matches 0 at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute if score #gs bz.var matches 1 run function nameless:grin/chase
execute if score #gs bz.var matches 2 run function nameless:grin/combo
execute if score #gs bz.var matches 3 run function nameless:grin/crouch
execute if score #gs bz.var matches 4 run function nameless:grin/flight
execute if score #gs bz.var matches 5 run function nameless:grin/stuck
execute if score #gs bz.var matches 6 run function nameless:grin/kick
execute if score #gs bz.var matches 7 run function nameless:grin/throw
execute if score #gs bz.var matches 8 run function nameless:grin/blink
execute if score #gs bz.var matches 9 run function nameless:grin/erupt
execute if score #gs bz.var matches 10 run function nameless:grin/roar
execute if score #gs bz.var matches 11 run function nameless:grin/recover
execute if score #gs bz.var matches 1 run function nameless:grin/phase_check
execute if score #gs bz.var matches 2 run function nameless:grin/phase_check
execute if score #gs bz.var matches 6 run function nameless:grin/phase_check
execute if score #gs bz.var matches 7 run function nameless:grin/phase_check
execute if score #gs bz.var matches 11 run function nameless:grin/phase_check
execute at @s run tp @e[type=interaction,tag=bz.ghit,limit=1] ~ ~ ~
