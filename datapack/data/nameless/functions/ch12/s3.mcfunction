execute if score #t bz.state matches 1 run function nameless:fx/freeze
execute if score #t bz.state matches 1 run effect give @a minecraft:resistance 120 4 true
execute if score #t bz.state matches 1 run title @a times 10 80 20
execute if score #t bz.state matches 1 run title @a subtitle {"text":"You did not remember him in time.","color":"gray","italic":true}
execute if score #t bz.state matches 1 run title @a title {"text":"TOO LATE","color":"dark_red"}
execute if score #t bz.state matches 1 run execute as @a at @s run playsound minecraft:entity.wither.spawn hostile @s ~ ~ ~ 0.6 0.5
execute if score #t bz.state matches 40 run tellraw @a ["",{"text":"<Eli> ","color":"dark_gray"},{"text":"i can't... hold... on...","color":"light_purple"}]
execute if score #t bz.state matches 60 run nameless fx @a meltdown 320
execute if score #t bz.state matches 90 run tellraw @a {"text":"<???> you are forgetting me","color":"dark_red"}
execute if score #t bz.state matches 130 run tellraw @a ["",{"text":"<???> ","color":"dark_red"},{"text":"forget forget forget","color":"dark_red","obfuscated":true}]
execute if score #t bz.state matches 130 run execute as @a at @s run playsound minecraft:entity.enderman.scream hostile @s ~ ~ ~ 1 0.5
execute if score #t bz.state matches 200 run tellraw @a {"text":"java.lang.IllegalStateException: Player has been forgotten","color":"red"}
execute if score #t bz.state matches 200 run execute as @a at @s run playsound minecraft:entity.ghast.hurt hostile @s ~ ~ ~ 1 0.5
execute if score #t bz.state matches 280 run tellraw @a {"text":"Saving world... failed","color":"red"}
execute if score #t bz.state matches 340 run execute as @a at @s run playsound minecraft:entity.elder_guardian.curse hostile @s ~ ~ ~ 1 0.6
execute if score #t bz.state matches 900.. run function nameless:end/do_reset
