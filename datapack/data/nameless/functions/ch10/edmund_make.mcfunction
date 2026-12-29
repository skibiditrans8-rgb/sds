execute in nameless:threshold run summon minecraft:armor_stand -2.50 64 4.50 {Tags:["bz.ent","bz.fig","bz.edfig","bz.lv_threshold","bz.rb","bz.new","bz.sk_e"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:command_block_minecart",Count:1b,tag:{CustomModelData:18}}],Rotation:[240f,0f]}
execute in nameless:threshold run summon minecraft:armor_stand -2.50 64 4.50 {Tags:["bz.ent","bz.fig","bz.edfig","bz.lv_threshold","bz.rh","bz.new","bz.sk_e"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:command_block_minecart",Count:1b,tag:{CustomModelData:21}}],Rotation:[240f,0f]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 0
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 0
function nameless:rig/pair
