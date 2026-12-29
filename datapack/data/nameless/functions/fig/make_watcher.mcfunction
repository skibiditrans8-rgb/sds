scoreboard players set #found bz.var 1
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.watcher","bz.rb","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:26}}]}
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.watcher","bz.rh","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:50}}]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 0
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 0
function nameless:rig/pair
execute facing entity @a[limit=1] feet rotated ~ 0 run tp @e[type=armor_stand,tag=bz.watcher,distance=..0.6] ~ ~ ~ ~ 0
scoreboard players set #mod bz.var 6
function nameless:util/rng
scoreboard players operation @e[type=armor_stand,tag=bz.watcher,tag=bz.rb,distance=..0.6] bz.id = #rng bz.var
scoreboard players set @e[type=armor_stand,tag=bz.watcher,tag=bz.rb,distance=..0.6] bz.wp 0
playsound nameless:nameless.breath hostile @a ~ ~1.6 ~ 1.8 0.8
