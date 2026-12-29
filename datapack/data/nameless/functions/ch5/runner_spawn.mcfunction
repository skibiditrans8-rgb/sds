kill @e[type=armor_stand,tag=bz.runner]
scoreboard players set #found bz.var 0
scoreboard players operation #cmin bz.var = #crumbN bz.var
scoreboard players remove #cmin bz.var 99
execute if score #cmin bz.var matches ..0 run scoreboard players set #cmin bz.var 1
scoreboard players operation #cand bz.var = #crumbN bz.var
scoreboard players remove #cand bz.var 20
execute if score #cand bz.var >= #cmin bz.var run function nameless:ch5/runner_try
execute if score #found bz.var matches 0 run function nameless:ch5/runner_oldest
