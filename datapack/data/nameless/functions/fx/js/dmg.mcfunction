execute if score #mild bz.var matches 1 run scoreboard players operation #jsdmg bz.var /= #c2 bz.var
execute unless score #indim bz.var matches 1 run scoreboard players set #jsdmg bz.var 0
execute store result score #hpNow bz.var run data get entity @s Health
scoreboard players operation #hpCap bz.var = #hpNow bz.var
scoreboard players remove #hpCap bz.var 1
execute if score #hpCap bz.var matches ..-1 run scoreboard players set #hpCap bz.var 0
execute if score #jsdmg bz.var > #hpCap bz.var run scoreboard players operation #jsdmg bz.var = #hpCap bz.var
execute if score #jsdmg bz.var matches ..0 run damage @s 0.01 nameless:scare
execute if score #jsdmg bz.var matches 1 run damage @s 1 nameless:nameless
execute if score #jsdmg bz.var matches 2 run damage @s 2 nameless:nameless
execute if score #jsdmg bz.var matches 3 run damage @s 3 nameless:nameless
execute if score #jsdmg bz.var matches 4 run damage @s 4 nameless:nameless
execute if score #jsdmg bz.var matches 5 run damage @s 5 nameless:nameless
execute if score #jsdmg bz.var matches 6 run damage @s 6 nameless:nameless
execute if score #jsdmg bz.var matches 7 run damage @s 7 nameless:nameless
execute if score #jsdmg bz.var matches 8 run damage @s 8 nameless:nameless
execute if score #jsdmg bz.var matches 9 run damage @s 9 nameless:nameless
execute if score #jsdmg bz.var matches 10 run damage @s 10 nameless:nameless
execute if score #jsdmg bz.var matches 11 run damage @s 11 nameless:nameless
execute if score #jsdmg bz.var matches 12 run damage @s 12 nameless:nameless
execute if score #jsdmg bz.var matches 13 run damage @s 13 nameless:nameless
execute if score #jsdmg bz.var matches 14 run damage @s 14 nameless:nameless
execute if score #jsdmg bz.var matches 15 run damage @s 15 nameless:nameless
execute if score #jsdmg bz.var matches 16 run damage @s 16 nameless:nameless
execute if score #jsdmg bz.var matches 17 run damage @s 17 nameless:nameless
execute if score #jsdmg bz.var matches 18 run damage @s 18 nameless:nameless
execute if score #jsdmg bz.var matches 19 run damage @s 19 nameless:nameless
execute if score #jsdmg bz.var matches 20 run damage @s 20 nameless:nameless
execute if score #jsdmg bz.var matches 21.. run damage @s 20 nameless:nameless
scoreboard players set #jsdmg bz.var 0
effect give @s minecraft:regeneration 6 1 true
