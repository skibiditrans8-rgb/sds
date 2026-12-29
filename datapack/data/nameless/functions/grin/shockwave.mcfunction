playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 2.4 0.6
playsound minecraft:block.anvil.land hostile @a ~ ~ ~ 1.6 0.5
playsound minecraft:entity.warden.attack_impact hostile @a ~ ~ ~ 2.4 0.7
particle minecraft:explosion ~ ~0.4 ~ 1.8 0.2 1.8 0 8 force
particle minecraft:block minecraft:magenta_concrete ~ ~0.3 ~ 2 0.3 2 0 120 force
function nameless:grin/ring
execute if entity @a[distance=..3.8] run scoreboard players set #lh bz.var 1
execute if score #lh bz.var matches 1 run scoreboard players set #hitdmg bz.var 13
execute if score #lh bz.var matches 1 run function nameless:grin/hurt
execute if score #lh bz.var matches 1 run nameless launch @a[distance=..4.5] 0.9 0.45
