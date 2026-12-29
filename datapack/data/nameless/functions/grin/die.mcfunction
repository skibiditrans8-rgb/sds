scoreboard players set #gSt bz.var 20
scoreboard players set #step bz.state 3
scoreboard players set #t bz.state 0
kill @e[type=item_display,tag=bz.kn]
kill @e[type=marker,tag=bz.lmk]
kill @e[type=marker,tag=bz.er]
execute as @e[type=armor_stand,tag=bz.gdecoy,tag=bz.rb] at @s run function nameless:rig/remove
kill @e[type=interaction,tag=bz.ghit]
bossbar set nameless:grin visible false
stopsound @a record
kill @e[type=armor_stand,tag=bz.shard]
kill @e[type=interaction,tag=bz.shbox]
kill @e[type=marker,tag=bz.orb]
scoreboard players set #gShard bz.var 0
effect give @a minecraft:resistance 90 4 true
effect clear @a minecraft:darkness
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] at @s run tp @s ~ 64 ~
