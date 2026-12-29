function nameless:ch9/safe_calc
execute if score #psafe bz.var matches 1 run function nameless:ch9/arun_pass
execute if score #psafe bz.var matches 0 if entity @a[distance=..1.6] run function nameless:ch9/arun_hit
