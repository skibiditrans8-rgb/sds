scoreboard players add #gmT bz.var 1
execute if score #gmT bz.var matches 5400.. if score #js bz.var matches 0 if score #chapter bz.state matches 1.. unless score #frozen bz.var matches 1 run function nameless:fx/gm_try
execute unless score #amb bz.var = #ambCur bz.var run function nameless:fx/amb_change
execute if score #amb bz.var matches 1.. run scoreboard players remove #ambT bz.var 1
execute if score #amb bz.var matches 1.. if score #ambT bz.var matches ..0 run function nameless:fx/amb_play
