scoreboard players set #found bz.var 1
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.m1hunt","bz.rb","bz.new","bz.sk_k"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:prismarine_crystals",Count:1b,tag:{CustomModelData:177}}]}
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.fig","bz.m1hunt","bz.rh","bz.new","bz.sk_k"],Invisible:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DisabledSlots:4144959,ArmorItems:[{},{},{},{id:"minecraft:echo_shard",Count:1b,tag:{CustomModelData:136}}]}
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.mode 0
scoreboard players set @e[type=armor_stand,tag=bz.new,tag=bz.rb] bz.hm 0
function nameless:rig/pair
execute facing entity @a[limit=1] feet rotated ~ 0 run tp @e[type=armor_stand,tag=bz.m1hunt,distance=..0.6] ~ ~ ~ ~ 0
scoreboard players set @e[type=armor_stand,tag=bz.m1hunt] bz.m1 5
scoreboard players set #cl bz.var 0
function nameless:m1/setup
