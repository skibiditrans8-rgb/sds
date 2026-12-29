scoreboard players set #bSt bz.var 12
scoreboard players set #bT bz.var 16
execute if score #bPh bz.var matches 3 run scoreboard players set #bT bz.var 12
scoreboard players set @s bz.mode 12
scoreboard players set @s bz.hm 3
playsound nameless:nameless.growl hostile @a ~ ~ ~ 2.0 0.6
playsound minecraft:entity.ghast.warn hostile @a ~ ~ ~ 2.5 0.7
execute unless score #fbHint bz.var matches 2.. run title @a actionbar {"text":"Hit the fireball to send it back!","color":"gold"}
scoreboard players add #fbHint bz.var 1
