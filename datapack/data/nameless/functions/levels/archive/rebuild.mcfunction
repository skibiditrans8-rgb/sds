kill @e[tag=bz.lv_archive]
execute in nameless:archive run function nameless:levels/archive/build
scoreboard players set #built_archive bz.var 1
scoreboard players set #prep_archive bz.var 0
