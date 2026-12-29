scoreboard players set #hitdmg bz.var 9
function nameless:grin/hurt
execute if score #blk bz.var matches 0 at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] run nameless launch @a[distance=..8] 2.2 0.75
execute if score #blk bz.var matches 1 at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] run nameless launch @a[distance=..8] 0.8 0.3
playsound minecraft:block.anvil.land hostile @a ~ ~ ~ 1.2 0.7
