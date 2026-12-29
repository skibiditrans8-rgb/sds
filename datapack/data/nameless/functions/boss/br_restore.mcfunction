scoreboard players set #brD1 bz.var 0
scoreboard players set #brD2 bz.var 0
scoreboard players set #brD3 bz.var 0
scoreboard players set #brD4 bz.var 0
scoreboard players set #bSm bz.var 0
kill @e[type=marker,tag=bz.smk]
execute unless entity @e[type=interaction,tag=bz.i_braz1] in nameless:threshold run summon minecraft:interaction -8.5 64.0 -2.5 {Tags:["bz.ent","bz.click","bz.lv_threshold","bz.i_braz1"],width:1.2f,height:1.4f,response:1b}
execute unless entity @e[type=interaction,tag=bz.i_braz2] in nameless:threshold run summon minecraft:interaction -4.5 64.0 -7.5 {Tags:["bz.ent","bz.click","bz.lv_threshold","bz.i_braz2"],width:1.2f,height:1.4f,response:1b}
execute unless entity @e[type=interaction,tag=bz.i_braz3] in nameless:threshold run summon minecraft:interaction 5.5 64.0 -7.5 {Tags:["bz.ent","bz.click","bz.lv_threshold","bz.i_braz3"],width:1.2f,height:1.4f,response:1b}
execute unless entity @e[type=interaction,tag=bz.i_braz4] in nameless:threshold run summon minecraft:interaction 9.5 64.0 -2.5 {Tags:["bz.ent","bz.click","bz.lv_threshold","bz.i_braz4"],width:1.2f,height:1.4f,response:1b}
function nameless:boss/br_off
