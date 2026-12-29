function nameless:rig/gstep_crawl
execute if entity @a[distance=..3.2] run function nameless:fig/w_gone
execute if score @s bz.life matches 200.. run function nameless:fig/w_end
