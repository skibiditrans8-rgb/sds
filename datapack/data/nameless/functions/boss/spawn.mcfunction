function nameless:boss/kill
execute in nameless:threshold run summon minecraft:armor_stand 0.50 64 8.50 {Tags:["bz.ent","bz.fig","bz.boss","bz.lv_threshold","bz.rb","bz.new","bz.sk_b"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:hopper_minecart",Count:1b,tag:{CustomModelData:60}}],Rotation:[180f,0f]}
execute in nameless:threshold run summon minecraft:armor_stand 0.50 64 8.50 {Tags:["bz.ent","bz.fig","bz.boss","bz.lv_threshold","bz.rh","bz.new","bz.sk_b"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:hopper_minecart",Count:1b,tag:{CustomModelData:80}}],Rotation:[180f,0f]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 0
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 0
function nameless:rig/pair
execute in nameless:threshold run summon minecraft:interaction 0.5 64 8.5 {width:1.6f,height:2.9f,Tags:["bz.ent","bz.bhit","bz.lv_threshold"]}
