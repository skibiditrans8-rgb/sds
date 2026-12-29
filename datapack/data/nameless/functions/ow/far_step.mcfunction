scoreboard players add #sT bz.var 1
scoreboard players add #sTot bz.var 1
execute unless entity @e[type=marker,tag=bz.sorigin,limit=1] run function nameless:ow/far_fallback
execute if score #sWhich bz.var matches 1.. if score #sTot bz.var matches 1800.. run function nameless:ow/far_giveup
execute if score #sWhich bz.var matches 1.. if score #sStage bz.var matches 0 run function nameless:ow/far_start
execute if score #sWhich bz.var matches 1.. if score #sStage bz.var matches 1 run function nameless:ow/far_wait
