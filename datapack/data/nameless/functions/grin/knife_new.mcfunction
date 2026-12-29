summon minecraft:item_display ~ ~ ~ {Tags:["bz.ent","bz.kn","bz.knew","bz.lv_missing"],item:{id:"minecraft:iron_sword",Count:1b},billboard:"center"}
tp @e[type=item_display,tag=bz.knew] ~ ~ ~ ~ ~
scoreboard players set @e[type=item_display,tag=bz.knew] bz.life 0
tag @e[type=item_display,tag=bz.knew] remove bz.knew
playsound minecraft:item.trident.throw hostile @a ~ ~ ~ 2 1.4
