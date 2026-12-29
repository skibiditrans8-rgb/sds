scoreboard players set #cap bz.var 4
scoreboard players set #capT bz.var 0
title @a times 0 26 16
title @a subtitle {"text":""}
title @a title {"text":"\uE00C","font":"nameless:scare"}
nameless fx @a hidechat 42
execute as @a at @s run playsound nameless:world.teleport hostile @s ~ ~ ~ 0.9 1.0
