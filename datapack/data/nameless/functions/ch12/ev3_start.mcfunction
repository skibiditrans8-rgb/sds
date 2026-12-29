scoreboard players set #evLen bz.var 500
title @a times 5 50 15
title @a subtitle {"text":"He moves when you do not see him.","color":"gray","italic":true}
title @a title {"text":"DON'T LOOK AWAY","color":"dark_red"}
execute as @a[limit=1] at @s run function nameless:fig/find_m1stare
execute unless entity @e[type=armor_stand,tag=bz.m1hunt] as @a[limit=1] at @s run function nameless:fig/find_m1stare2
execute unless entity @e[type=armor_stand,tag=bz.m1hunt] run scoreboard players set #ev bz.var 0
