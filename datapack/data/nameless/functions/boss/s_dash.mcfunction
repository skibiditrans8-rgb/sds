function nameless:boss/fstep_dash
execute if entity @a[distance=..2.4] run function nameless:boss/dash_hit
execute if score #bSt bz.var matches 4 if score #bT bz.var matches ..0 run function nameless:boss/dash_end
