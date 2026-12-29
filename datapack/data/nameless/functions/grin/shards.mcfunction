scoreboard players set #gShard bz.var 4
summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.orb","bz.lv_missing"]}
summon minecraft:armor_stand ~ ~1 ~ {Tags:["bz.ent","bz.shard","bz.sh1","bz.lv_missing"],Small:1b,Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,ArmorItems:[{},{},{},{id:"minecraft:disc_fragment_5",Count:1b,tag:{CustomModelData:165}}]}
summon minecraft:interaction ~ ~1 ~ {Tags:["bz.ent","bz.shbox","bz.sh1","bz.lv_missing"],width:1.1f,height:1.3f,response:1b}
scoreboard players set @e[type=interaction,tag=bz.shbox,tag=bz.sh1,limit=1] bz.life 0
summon minecraft:armor_stand ~ ~1 ~ {Tags:["bz.ent","bz.shard","bz.sh2","bz.lv_missing"],Small:1b,Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,ArmorItems:[{},{},{},{id:"minecraft:disc_fragment_5",Count:1b,tag:{CustomModelData:165}}]}
summon minecraft:interaction ~ ~1 ~ {Tags:["bz.ent","bz.shbox","bz.sh2","bz.lv_missing"],width:1.1f,height:1.3f,response:1b}
scoreboard players set @e[type=interaction,tag=bz.shbox,tag=bz.sh2,limit=1] bz.life 0
summon minecraft:armor_stand ~ ~1 ~ {Tags:["bz.ent","bz.shard","bz.sh3","bz.lv_missing"],Small:1b,Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,ArmorItems:[{},{},{},{id:"minecraft:disc_fragment_5",Count:1b,tag:{CustomModelData:165}}]}
summon minecraft:interaction ~ ~1 ~ {Tags:["bz.ent","bz.shbox","bz.sh3","bz.lv_missing"],width:1.1f,height:1.3f,response:1b}
scoreboard players set @e[type=interaction,tag=bz.shbox,tag=bz.sh3,limit=1] bz.life 0
summon minecraft:armor_stand ~ ~1 ~ {Tags:["bz.ent","bz.shard","bz.sh4","bz.lv_missing"],Small:1b,Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,ArmorItems:[{},{},{},{id:"minecraft:disc_fragment_5",Count:1b,tag:{CustomModelData:165}}]}
summon minecraft:interaction ~ ~1 ~ {Tags:["bz.ent","bz.shbox","bz.sh4","bz.lv_missing"],width:1.1f,height:1.3f,response:1b}
scoreboard players set @e[type=interaction,tag=bz.shbox,tag=bz.sh4,limit=1] bz.life 0
execute as @a at @s run playsound minecraft:entity.evoker.prepare_summon hostile @s ~ ~ ~ 1.2 0.6
tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"Every face I ate will stand in front of me.","color":"dark_purple"}]
schedule function nameless:grin/shard_hint 60t
