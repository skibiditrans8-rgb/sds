function nameless:rig/gstep_run
execute if entity @a[distance=..2.2] run function nameless:fig/w_blackout
execute if score @s bz.life matches 140.. run function nameless:fig/w_end
