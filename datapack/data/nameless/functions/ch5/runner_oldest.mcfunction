scoreboard players operation #cand bz.var = #cmin bz.var
execute as @e[type=marker,tag=bz.crumb] if score @s bz.id = #cand bz.var at @s unless entity @a[distance=..14] run function nameless:ch5/runner_make
