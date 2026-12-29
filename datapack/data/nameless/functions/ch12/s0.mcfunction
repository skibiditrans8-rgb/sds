execute if score #t bz.state matches 5 run title @a times 10 90 20
execute if score #t bz.state matches 5 run title @a subtitle {"text":"He remembers you now.","color":"gray","italic":true}
execute if score #t bz.state matches 5 run title @a title {"text":"THE END OF THE BEGINNING","color":"dark_red"}
execute if score #t bz.state matches 5 run execute as @a at @s run playsound minecraft:block.end_portal.spawn master @s ~ ~ ~ 0.6 0.5
execute if score #t bz.state matches 90 run nameless fx @a glitch 20
execute if score #t bz.state matches 120 run nameless fx @a glitch 40
execute if score #t bz.state matches 120 run execute as @a at @s run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 1 0.6
execute if score #t bz.state matches 140 run tellraw @a {"text":"Saving world...","color":"gray"}
execute if score #t bz.state matches 160 run nameless fx @a error 70
execute if score #t bz.state matches 160 run tellraw @a {"text":"java.lang.NullPointerException: \"eli\" is null","color":"red"}
execute if score #t bz.state matches 185 run tellraw @a {"text":"Internal Exception: java.io.IOException: Connection closed by the world","color":"red"}
execute if score #t bz.state matches 228 run nameless fx @a shutdown 130
execute if score #t bz.state matches 228 run scoreboard players set #step bz.state 1
execute if score #t bz.state matches 228 run scoreboard players set #t bz.state 0
