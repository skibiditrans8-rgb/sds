scoreboard players set #found bz.var 1
function nameless:fx/freeze
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.capfig","bz.rb","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:furnace_minecart",Count:1b,tag:{CustomModelData:31}}]}
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.capfig","bz.rh","bz.new"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:chest_minecart",Count:1b,tag:{CustomModelData:55}}]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 2
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 5
function nameless:rig/pair
execute facing entity @a[limit=1] feet rotated ~-75 0 run tp @e[type=armor_stand,tag=bz.capfig,distance=..0.6] ~ ~ ~ ~ 0
scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.id 6
scoreboard players set @e[type=armor_stand,tag=bz.rb,tag=bz.capfig] bz.life 0
