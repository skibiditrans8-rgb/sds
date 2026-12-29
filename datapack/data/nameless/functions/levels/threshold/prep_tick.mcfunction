scoreboard players add #prep_threshold bz.var 1
execute if score #prep_threshold bz.var matches 60.. in nameless:threshold unless block 0 63 0 minecraft:jigsaw run function nameless:levels/threshold/rebuild
