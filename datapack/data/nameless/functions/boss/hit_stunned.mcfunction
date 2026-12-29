scoreboard players operation #hDmg bz.var = #hBase bz.var
execute if score #hCrit bz.var matches 0 run scoreboard players operation #hDmg bz.var /= #c6 bz.var
scoreboard players operation #hDmg bz.var *= #bSince bz.var
scoreboard players operation #hDmg bz.var /= #c12 bz.var
scoreboard players operation #bHP bz.var -= #hDmg bz.var
execute if score #bHP bz.var matches ..0 run scoreboard players set #bHP bz.var 0
function nameless:boss/bar
execute if score #bSince bz.var matches 8.. run function nameless:boss/hit_fx
execute if score #bSince bz.var matches 8.. if score #hCrit bz.var matches 1 run function nameless:boss/hit_crit_fx
execute if score #hCrit bz.var matches 0 run scoreboard players add #bNc bz.var 1
execute if score #bNc bz.var matches 6.. run function nameless:boss/nc_hint
