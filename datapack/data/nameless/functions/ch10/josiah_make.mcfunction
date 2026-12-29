summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.josiah","bz.lv_threshold","bz.rb","bz.new","bz.sk_j"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:command_block_minecart",Count:1b,tag:{CustomModelData:22}}]}
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.josiah","bz.lv_threshold","bz.rh","bz.new","bz.sk_j"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:command_block_minecart",Count:1b,tag:{CustomModelData:25}}]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 0
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 0
function nameless:rig/pair
execute facing entity @a[limit=1] feet rotated ~ 0 run tp @e[type=armor_stand,tag=bz.josiah,distance=..0.6] ~ ~ ~ ~ 0
