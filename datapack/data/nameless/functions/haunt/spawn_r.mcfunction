scoreboard players set #found bz.var 1
kill @e[type=armor_stand,tag=bz.peeker]
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.peeker","bz.rb","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:46}}]}
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.peeker","bz.rh","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:57}}]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 9
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 7
function nameless:rig/pair
tp @e[type=armor_stand,tag=bz.peeker] ^-0.05 ^ ^-1.4 ~ 0
scoreboard players set @e[type=armor_stand,tag=bz.peeker] bz.id 0
scoreboard players set #peek bz.var 1
scoreboard players set #peekT bz.var 0
scoreboard players set #peekSee bz.var 0
scoreboard players set #mod bz.var 17
function nameless:util/rng
scoreboard players operation #peekLim bz.var = #rng bz.var
scoreboard players add #peekLim bz.var 14
