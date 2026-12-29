scoreboard players set #mod bz.var 700
function nameless:util/rng
scoreboard players operation #boT bz.var = #rng bz.var
scoreboard players add #boT bz.var 1800
scoreboard players operation #aTmp bz.var = #pages bz.var
scoreboard players set #aK bz.var 230
scoreboard players operation #aTmp bz.var *= #aK bz.var
scoreboard players operation #boT bz.var -= #aTmp bz.var
