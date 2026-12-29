data remove entity @s attack
scoreboard players add @s bz.life 1
particle minecraft:block minecraft:magenta_concrete ~ ~0.7 ~ 0.3 0.3 0.3 0 20 force
playsound minecraft:entity.warden.hurt hostile @a ~ ~1 ~ 1.2 1.8
execute if score @s bz.life matches 2.. run function nameless:grin/shard_break4
