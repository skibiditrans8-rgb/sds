scoreboard players set #found bz.var 1
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.aroam","bz.lv_archive","bz.rb","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:27}}]}
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.aroam","bz.lv_archive","bz.rh","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:51}}]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 1
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 1
function nameless:rig/pair
execute facing entity @a[limit=1] feet rotated ~ 0 run tp @e[type=armor_stand,tag=bz.aroam,distance=..0.6] ~ ~ ~ ~ 0
function nameless:ch9/scale_roam
playsound nameless:nameless.growl hostile @a ~ ~ ~ 1.6 0.8
