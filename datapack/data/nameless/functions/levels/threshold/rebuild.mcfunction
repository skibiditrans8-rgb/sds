kill @e[tag=bz.lv_threshold]
execute in nameless:threshold run function nameless:levels/threshold/build
scoreboard players set #built_threshold bz.var 1
scoreboard players set #prep_threshold bz.var 0
