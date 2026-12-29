scoreboard players set #gDc bz.var 0
effect give @a minecraft:darkness 5 0 true
execute as @a at @s run playsound minecraft:entity.enderman.stare hostile @s ~ ~ ~ 0.8 0.5
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] positioned ~6 ~ ~2 run summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.lv_missing","bz.gdecoy","bz.rb","bz.new","bz.sk_p"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:phantom_membrane",Count:1b,tag:{CustomModelData:169}}]}
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] positioned ~6 ~ ~2 run summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.lv_missing","bz.gdecoy","bz.rh","bz.new","bz.sk_p"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:disc_fragment_5",Count:1b,tag:{CustomModelData:165}}]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 2
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 4
function nameless:rig/pair
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] positioned ~-6 ~ ~-2 run summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.lv_missing","bz.gdecoy","bz.rb","bz.new","bz.sk_p"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:phantom_membrane",Count:1b,tag:{CustomModelData:169}}]}
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] positioned ~-6 ~ ~-2 run summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.lv_missing","bz.gdecoy","bz.rh","bz.new","bz.sk_p"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:disc_fragment_5",Count:1b,tag:{CustomModelData:165}}]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 2
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 4
function nameless:rig/pair
