execute in nameless:collapse run summon minecraft:armor_stand -19.5 64 49.5 {Tags:["bz.ent","bz.fig","bz.chaser","bz.rb","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:furnace_minecart",Count:1b,tag:{CustomModelData:31}}],Rotation:[-90f,0f]}
execute in nameless:collapse run summon minecraft:armor_stand -19.5 64 49.5 {Tags:["bz.ent","bz.fig","bz.chaser","bz.rh","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:55}}],Rotation:[-90f,0f]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 2
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 5
function nameless:rig/pair
scoreboard players set @e[type=armor_stand,tag=bz.chaser,tag=bz.rb] bz.life 0
execute in nameless:collapse run playsound nameless:monster.scream_far hostile @a -19.5 65 49.5 4 0.9
