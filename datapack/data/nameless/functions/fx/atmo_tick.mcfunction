execute unless score #atmI bz.var matches 1 run function nameless:fx/atmo_init
scoreboard players remove #atmT bz.var 1
execute if score #atmT bz.var matches ..0 run function nameless:fx/atmo_next
