scoreboard players set #found bz.var 1
summon minecraft:armor_stand ~ ~ ~ {Tags:["bz.ent","bz.dop"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,ArmorItems:[{id:"minecraft:leather_boots",Count:1b,tag:{display:{color:1315860}}},{id:"minecraft:leather_leggings",Count:1b,tag:{display:{color:1315860}}},{id:"minecraft:leather_chestplate",Count:1b,tag:{display:{color:1315860}}},{}]}
execute as @a[limit=1] run loot replace entity @e[type=armor_stand,tag=bz.dop,limit=1] armor.head loot nameless:doppel
scoreboard players set @e[type=armor_stand,tag=bz.dop] bz.life 0
