scoreboard players set #c100 bz.var 100
scoreboard players set #c1200 bz.var 1200
scoreboard players set #stage bz.var 0
execute if score #tleft bz.var matches ..54000 run scoreboard players set #stage bz.var 1
execute if score #tleft bz.var matches ..36000 run scoreboard players set #stage bz.var 2
execute if score #tleft bz.var matches ..24000 run scoreboard players set #stage bz.var 3
execute if score #tleft bz.var matches ..12000 run scoreboard players set #stage bz.var 4
execute if score #tleft bz.var matches ..6000 run scoreboard players set #stage bz.var 5
execute if score #stage bz.var matches 0 run scoreboard players set #pace bz.var 100
execute if score #stage bz.var matches 1 run scoreboard players set #pace bz.var 80
execute if score #stage bz.var matches 2 run scoreboard players set #pace bz.var 65
execute if score #stage bz.var matches 3 run scoreboard players set #pace bz.var 50
execute if score #stage bz.var matches 4 run scoreboard players set #pace bz.var 38
execute if score #stage bz.var matches 5 run scoreboard players set #pace bz.var 28
execute if score #stage bz.var matches 0 run scoreboard players set #hpace bz.var 100
execute if score #stage bz.var matches 1 run scoreboard players set #hpace bz.var 85
execute if score #stage bz.var matches 2 run scoreboard players set #hpace bz.var 74
execute if score #stage bz.var matches 3 run scoreboard players set #hpace bz.var 62
execute if score #stage bz.var matches 4 run scoreboard players set #hpace bz.var 52
execute if score #stage bz.var matches 5 run scoreboard players set #hpace bz.var 44
