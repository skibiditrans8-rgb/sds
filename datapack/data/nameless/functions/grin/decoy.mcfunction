scoreboard players add @s bz.life 1
execute at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
function nameless:rig/gstep_chase
execute at @s if entity @a[distance=..3] run function nameless:grin/decoy_gone
execute if score @s bz.life matches 90.. at @s run function nameless:grin/decoy_gone
