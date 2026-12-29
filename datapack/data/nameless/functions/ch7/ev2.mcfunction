scoreboard players set #ev bz.var 1
tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"who stood next to him?","color":"dark_red","italic":true}]
execute as @a at @s run playsound nameless:nameless.whisper hostile @s ~ ~ ~ 0.8 0.9
