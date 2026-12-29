function nameless:rig/gstep_walk
execute if entity @a[distance=..4.5] run function nameless:fig/watcher_seen
execute if score @s bz.life matches 360.. run function nameless:fig/w_end
