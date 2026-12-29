kill @e[type=armor_stand,tag=bz.shard,tag=bz.sh4,limit=1]
particle minecraft:explosion ~ ~0.7 ~ 0 0 0 0 1 force
particle minecraft:block minecraft:black_concrete ~ ~0.7 ~ 0.3 0.4 0.3 0 50 force
playsound minecraft:block.glass.break hostile @a ~ ~1 ~ 2 0.5
playsound minecraft:entity.enderman.scream hostile @a ~ ~1 ~ 1.6 1.4
scoreboard players remove #gShard bz.var 1
execute if score #gShard bz.var matches ..0 run function nameless:grin/shards_down
kill @s
