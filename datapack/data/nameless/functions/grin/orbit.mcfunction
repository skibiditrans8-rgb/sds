execute as @e[type=marker,tag=bz.orb,limit=1] at @s run tp @s ~ ~ ~ ~5 0
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] positioned ~ ~1.0 ~ rotated as @e[type=marker,tag=bz.orb,limit=1] run tp @e[type=armor_stand,tag=bz.shard,tag=bz.sh1,limit=1] ^ ^ ^3.4
execute as @e[type=armor_stand,tag=bz.shard,tag=bz.sh1,limit=1] at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute at @e[type=armor_stand,tag=bz.shard,tag=bz.sh1,limit=1] run tp @e[type=interaction,tag=bz.shbox,tag=bz.sh1,limit=1] ~ ~0.15 ~
execute as @e[type=interaction,tag=bz.shbox,tag=bz.sh1,limit=1] at @s if data entity @s attack run function nameless:grin/shard_hit1
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] positioned ~ ~1.0 ~ rotated as @e[type=marker,tag=bz.orb,limit=1] run tp @e[type=armor_stand,tag=bz.shard,tag=bz.sh2,limit=1] ^3.4 ^ ^
execute as @e[type=armor_stand,tag=bz.shard,tag=bz.sh2,limit=1] at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute at @e[type=armor_stand,tag=bz.shard,tag=bz.sh2,limit=1] run tp @e[type=interaction,tag=bz.shbox,tag=bz.sh2,limit=1] ~ ~0.15 ~
execute as @e[type=interaction,tag=bz.shbox,tag=bz.sh2,limit=1] at @s if data entity @s attack run function nameless:grin/shard_hit2
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] positioned ~ ~1.0 ~ rotated as @e[type=marker,tag=bz.orb,limit=1] run tp @e[type=armor_stand,tag=bz.shard,tag=bz.sh3,limit=1] ^ ^ ^-3.4
execute as @e[type=armor_stand,tag=bz.shard,tag=bz.sh3,limit=1] at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute at @e[type=armor_stand,tag=bz.shard,tag=bz.sh3,limit=1] run tp @e[type=interaction,tag=bz.shbox,tag=bz.sh3,limit=1] ~ ~0.15 ~
execute as @e[type=interaction,tag=bz.shbox,tag=bz.sh3,limit=1] at @s if data entity @s attack run function nameless:grin/shard_hit3
execute at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] positioned ~ ~1.0 ~ rotated as @e[type=marker,tag=bz.orb,limit=1] run tp @e[type=armor_stand,tag=bz.shard,tag=bz.sh4,limit=1] ^-3.4 ^ ^
execute as @e[type=armor_stand,tag=bz.shard,tag=bz.sh4,limit=1] at @s facing entity @a[limit=1,sort=nearest] feet rotated ~ 0 run tp @s ~ ~ ~ ~ 0
execute at @e[type=armor_stand,tag=bz.shard,tag=bz.sh4,limit=1] run tp @e[type=interaction,tag=bz.shbox,tag=bz.sh4,limit=1] ~ ~0.15 ~
execute as @e[type=interaction,tag=bz.shbox,tag=bz.sh4,limit=1] at @s if data entity @s attack run function nameless:grin/shard_hit4
execute if score #gShard bz.var matches 1.. at @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] run particle minecraft:dust 0.9 0.05 0.9 1 ~ ~2 ~ 1.6 1.4 1.6 0 3 force
