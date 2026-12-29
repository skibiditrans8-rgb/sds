kill @e[type=armor_stand,tag=bz.shard]
kill @e[type=interaction,tag=bz.shbox]
kill @e[type=marker,tag=bz.orb]
scoreboard players set #gShard bz.var 0
execute as @e[type=armor_stand,tag=bz.grin,tag=bz.rb] at @s run function nameless:rig/remove
execute as @e[type=armor_stand,tag=bz.gdecoy,tag=bz.rb] at @s run function nameless:rig/remove
kill @e[type=interaction,tag=bz.ghit]
kill @e[type=item_display,tag=bz.kn]
kill @e[type=marker,tag=bz.lmk]
kill @e[type=marker,tag=bz.er]
bossbar remove nameless:grin
stopsound @a record
