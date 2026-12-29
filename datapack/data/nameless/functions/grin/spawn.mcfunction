function nameless:grin/clear
execute in nameless:missing run summon minecraft:armor_stand 0.50 64 -9.50 {Tags:["bz.ent","bz.fig","bz.lv_missing","bz.keep","bz.grin","bz.rb","bz.new","bz.sk_p"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:disc_fragment_5",Count:1b,tag:{CustomModelData:139}}],Rotation:[0f,0f]}
execute in nameless:missing run summon minecraft:armor_stand 0.50 64 -9.50 {Tags:["bz.ent","bz.fig","bz.lv_missing","bz.keep","bz.grin","bz.rh","bz.new","bz.sk_p"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:disc_fragment_5",Count:1b,tag:{CustomModelData:165}}],Rotation:[0f,0f]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 0
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 4
function nameless:rig/pair
execute in nameless:missing run summon minecraft:interaction 0.50 64 -9.50 {Tags:["bz.ent","bz.ghit","bz.lv_missing"],width:1.8f,height:3.8f,response:1b}
execute in nameless:missing run particle minecraft:block minecraft:magenta_concrete 0.5 66 -9.5 0.8 1.6 0.8 0 120 force
execute in nameless:missing run particle minecraft:block minecraft:black_concrete 0.5 66 -9.5 0.8 1.6 0.8 0 120 force
execute as @a at @s run playsound nameless:glitch.burst hostile @s ~ ~ ~ 1 0.6
execute as @a at @s run playsound minecraft:entity.warden.emerge hostile @s ~ ~ ~ 1 0.7
scoreboard players set #gSt bz.var 0
scoreboard players set #gT bz.var 0
scoreboard players set #gPh bz.var 1
scoreboard players set #gHP bz.var 1200
scoreboard players set #gCd bz.var 30
scoreboard players set #gSince bz.var 12
scoreboard players set #gDmg bz.var 10
scoreboard players set #gDc bz.var 0
scoreboard players set #gRec bz.var 10
