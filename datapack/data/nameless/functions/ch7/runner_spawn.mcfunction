execute in nameless:house run summon minecraft:armor_stand 1.5 64 24.5 {Tags:["bz.ent","bz.fig","bz.hrunner","bz.lv_house","bz.rb","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:furnace_minecart",Count:1b,tag:{CustomModelData:31}}],Rotation:[180f,0f]}
execute in nameless:house run summon minecraft:armor_stand 1.5 64 24.5 {Tags:["bz.ent","bz.fig","bz.hrunner","bz.lv_house","bz.rh","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:55}}],Rotation:[180f,0f]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 2
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 5
function nameless:rig/pair
scoreboard players set @e[type=armor_stand,tag=bz.hrunner,tag=bz.rb] bz.life 0
execute in nameless:house run playsound nameless:monster.scream_far hostile @a 1.5 65 24.5 3 1.1
