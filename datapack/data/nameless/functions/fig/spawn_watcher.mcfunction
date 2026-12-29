kill @e[type=armor_stand,tag=bz.watcher]
scoreboard players set #wseen bz.var 0
function nameless:fx/busyc
execute if score #busyC bz.var matches 0 as @a[limit=1] at @s run function nameless:fig/find_watcher
