function nameless:fx/unfreeze
execute as @a run function nameless:ch12/kit
tellraw @a {"text":"Three notes... a computer... Three days.","color":"gray","italic":true}
tellraw @a ["",{"text":"<???> ","color":"dark_gray"},{"text":"find all three. open LANTERN. before he does.","color":"light_purple"}]
tellraw @a ["",{"text":"Disc I:  X ","color":"light_purple"},{"score":{"name":"#d1x","objective":"bz.var"}},{"text":"   Z ","color":"light_purple"},{"score":{"name":"#d1z","objective":"bz.var"}}]
tellraw @a ["",{"text":"Disc II:  X ","color":"light_purple"},{"score":{"name":"#d2x","objective":"bz.var"}},{"text":"   Z ","color":"light_purple"},{"score":{"name":"#d2z","objective":"bz.var"}}]
tellraw @a ["",{"text":"Disc III:  X ","color":"light_purple"},{"score":{"name":"#d3x","objective":"bz.var"}},{"text":"   Z ","color":"light_purple"},{"score":{"name":"#d3z","objective":"bz.var"}}]
tellraw @a ["",{"text":"You have three Minecraft days (60 minutes). Lost something? ","color":"gray"},{"text":"[Get it back]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger bz.help set 8"}}]
scoreboard players set #step bz.state 2
scoreboard players set #t bz.state 0
