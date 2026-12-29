scoreboard players set #bo bz.var 1
scoreboard players set #boT bz.var 150
scoreboard players operation #aTmp bz.var = #pages bz.var
scoreboard players set #aK bz.var 13
scoreboard players operation #aTmp bz.var *= #aK bz.var
scoreboard players operation #boT bz.var -= #aTmp bz.var
execute as @e[type=armor_stand,tag=bz.rb,tag=bz.aroam] run function nameless:rig/remove
title @a times 5 70 10
title @a subtitle {"text":"The light is dying — stand by a lantern!","color":"red","italic":true}
title @a title {"text":"","color":"red"}
execute as @a at @s run playsound nameless:nameless.whisper hostile @s ~ ~ ~ 1.0 0.7
execute as @a at @s run playsound nameless:world.lantern block @s ~ ~ ~ 0.8 0.5
