scoreboard players set #mod bz.var 600
function nameless:util/rng
scoreboard players operation #roamT bz.var = #rng bz.var
scoreboard players add #roamT bz.var 1500
scoreboard players operation #aTmp bz.var = #pages bz.var
scoreboard players set #aK bz.var 140
scoreboard players operation #aTmp bz.var *= #aK bz.var
scoreboard players operation #roamT bz.var -= #aTmp bz.var
