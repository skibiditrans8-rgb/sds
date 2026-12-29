execute as @e[type=marker,tag=bz.crumb] if score @s bz.id = #cand bz.var at @s run function nameless:ch5/runner_chk
scoreboard players remove #cand bz.var 4
execute if score #found bz.var matches 0 if score #cand bz.var >= #cmin bz.var run function nameless:ch5/runner_try
