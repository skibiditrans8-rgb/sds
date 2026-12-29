scoreboard players add @s bz.life 1
function nameless:rig/gstep_run
execute if score @s bz.life matches 70.. run function nameless:rig/remove
execute unless entity @a[distance=..24] run function nameless:rig/remove
