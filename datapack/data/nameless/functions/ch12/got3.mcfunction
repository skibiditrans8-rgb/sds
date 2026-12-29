scoreboard players set #got3 bz.var 1
give @a[limit=1] minecraft:nautilus_shell{CustomModelData:200,nameless_disk:3,display:{Name:'{"text":"Disc III","color":"light_purple","italic":false}',Lore:['{"text":"Eli Mercer","color":"gray"}']}}
execute as @a at @s run playsound nameless:disk.take master @s ~ ~ ~ 1 1
nameless fx @a glitch 30
particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.5 0.3 0.3 80 force
execute at @e[type=marker,tag=bz.site3,limit=1] run function nameless:ch12/lights_out
function nameless:ch12/count
