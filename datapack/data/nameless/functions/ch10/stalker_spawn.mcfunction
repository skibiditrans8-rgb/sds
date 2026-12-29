execute in nameless:threshold run summon minecraft:armor_stand 0.50 64 10.50 {Tags:["bz.ent","bz.fig","bz.stalker","bz.lv_threshold","bz.rb","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:27}}],Rotation:[0f,0f]}
execute in nameless:threshold run summon minecraft:armor_stand 0.50 64 10.50 {Tags:["bz.ent","bz.fig","bz.stalker","bz.lv_threshold","bz.rh","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:51}}],Rotation:[0f,0f]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 1
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 1
function nameless:rig/pair
scoreboard players set @e[type=armor_stand,tag=bz.stalker,tag=bz.rb] bz.wp 5
scoreboard players set #stT bz.var 0
