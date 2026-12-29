scoreboard players add #rigN bz.var 1
scoreboard players operation @e[type=armor_stand,tag=bz.new] bz.rig = #rigN bz.var
scoreboard players set @e[type=armor_stand,tag=bz.new] bz.anim 0
scoreboard players set @e[type=armor_stand,tag=bz.new] bz.shown -1
scoreboard players set @e[type=armor_stand,tag=bz.new] bz.wp 0
scoreboard players set @e[type=armor_stand,tag=bz.new] bz.life 0
tag @e[type=armor_stand,tag=bz.new] remove bz.new
