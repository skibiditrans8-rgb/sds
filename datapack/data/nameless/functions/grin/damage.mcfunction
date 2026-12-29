scoreboard players operation #hDmg bz.var = #hBase bz.var
execute if score #hCrit bz.var matches 0 run scoreboard players operation #hDmg bz.var *= #c6 bz.var
execute if score #hCrit bz.var matches 0 run scoreboard players operation #hDmg bz.var /= #c10 bz.var
execute if score #gSince bz.var matches ..11 run scoreboard players operation #hDmg bz.var *= #gSince bz.var
execute if score #gSince bz.var matches ..11 run scoreboard players operation #hDmg bz.var /= #c12 bz.var
execute if score #gSt bz.var matches 5 run scoreboard players operation #hDmg bz.var *= #c2 bz.var
scoreboard players operation #gHP bz.var -= #hDmg bz.var
particle minecraft:damage_indicator ~ ~2.2 ~ 0.5 0.6 0.5 0.1 8 force
playsound minecraft:entity.warden.hurt hostile @a ~ ~2 ~ 1.4 1.2
execute if score #hCrit bz.var matches 1 run playsound minecraft:entity.player.attack.crit player @a ~ ~1 ~ 1.4 1
function nameless:grin/bar
execute if score #gHP bz.var matches ..0 run function nameless:grin/die
