execute if score #chapter bz.state matches 1..2 run function nameless:fx/atmo_tick
execute if score #chapter bz.state matches 4 if score #step bz.state matches ..1 run function nameless:fx/atmo_tick
execute if score #chapter bz.state matches 8 if score #step bz.state matches ..2 run function nameless:fx/atmo_tick
