execute unless score #frozen bz.var matches 1 run attribute @a[limit=1] minecraft:generic.movement_speed modifier add 6f1f0e1a-3b8a-4b53-9a31-0c5d7f3a9b21 bz.freeze -1 multiply
kill @e[type=marker,tag=bz.freezespot]
execute at @a[limit=1,nbt={OnGround:1b}] run summon minecraft:marker ~ ~ ~ {Tags:["bz.ent","bz.freezespot"]}
scoreboard players set #frozen bz.var 1
