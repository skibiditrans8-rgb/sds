execute if score #t bz.state matches 60 run execute if score #exchange bz.var matches 1 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_stone hostile @s ^-5 ^ ^2 2.0 0.95
execute if score #t bz.state matches 60 run execute if score #exchange bz.var matches 2 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_wood hostile @s ^2.5 ^ ^-2 1.6 0.9
execute if score #t bz.state matches 60 run execute if score #exchange bz.var matches 3 run execute as @a[limit=1] at @s rotated ~ 0 run playsound nameless:nameless.knock_wood hostile @s ^ ^1.5 ^-0.6 2.0 0.75
execute if score #t bz.state matches 130 run execute if score #exchange bz.var matches 1 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"…you are…","color":"dark_red","italic":true}]
execute if score #t bz.state matches 130 run execute if score #exchange bz.var matches 2 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"…there…?","color":"dark_red","italic":true}]
execute if score #t bz.state matches 130 run execute if score #exchange bz.var matches 2 run function nameless:fig/spawn_watcher
execute if score #t bz.state matches 130 run execute if score #exchange bz.var matches 3 run tellraw @a ["",{"text":"<???> ","color":"dark_gray","obfuscated":false},{"text":"YOU CAME BACK","color":"dark_red","italic":true}]
execute if score #t bz.state matches 190.. if score #exchange bz.var matches 3.. run function nameless:ch4/finish
execute if score #t bz.state matches 320.. if score #exchange bz.var matches ..2 run function nameless:ch4/again
