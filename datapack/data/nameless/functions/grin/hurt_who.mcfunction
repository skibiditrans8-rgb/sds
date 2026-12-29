execute if score @s bz.bt matches 5.. rotated ~ 0 positioned ^ ^ ^20 if entity @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1,distance=..21] run scoreboard players set #blk bz.var 1
execute if score #blk bz.var matches 1 run function nameless:grin/blocked
execute if score #blk bz.var matches 0 run function nameless:grin/dmg_do
