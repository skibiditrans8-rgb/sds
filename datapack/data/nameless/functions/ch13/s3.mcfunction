execute if score #t bz.state matches 2..140 as @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] at @s run function nameless:grin/convulse
execute if score #t bz.state matches 1 run execute as @a at @s run playsound minecraft:entity.warden.hurt hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 8 run execute as @a at @s run playsound minecraft:entity.enderman.scream hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 22 run execute as @a at @s run playsound minecraft:entity.goat.screaming.death hostile @s ~ ~ ~ 2 0.55
execute if score #t bz.state matches 36 run execute as @a at @s run playsound minecraft:entity.ghast.scream hostile @s ~ ~ ~ 2 0.6
execute if score #t bz.state matches 50 run execute as @a at @s run playsound minecraft:entity.wither.hurt hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 62 run execute as @a at @s run playsound minecraft:entity.warden.angry hostile @s ~ ~ ~ 2 0.7
execute if score #t bz.state matches 66 run execute as @a at @s run playsound minecraft:entity.enderman.scream hostile @s ~ ~ ~ 2 0.7
execute if score #t bz.state matches 80 run execute as @a at @s run playsound minecraft:entity.ghast.death hostile @s ~ ~ ~ 2 0.6
execute if score #t bz.state matches 92 run execute as @a at @s run playsound minecraft:entity.goat.screaming.hurt hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 104 run execute as @a at @s run playsound minecraft:entity.goat.screaming.death hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 106 run execute as @a at @s run playsound minecraft:entity.enderman.scream hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 120 run execute as @a at @s run playsound minecraft:entity.ravager.roar hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 128 run execute as @a at @s run playsound minecraft:entity.elder_guardian.curse hostile @s ~ ~ ~ 2 0.6
execute if score #t bz.state matches 130 run execute as @a at @s run playsound minecraft:entity.warden.sonic_boom hostile @s ~ ~ ~ 2 0.6
execute if score #t bz.state matches 146 run execute as @a at @s run playsound minecraft:entity.warden.death hostile @s ~ ~ ~ 2 0.55
execute if score #t bz.state matches 146 run execute as @a at @s run playsound minecraft:entity.wither.death hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 147 run execute as @a at @s run playsound minecraft:entity.enderman.death hostile @s ~ ~ ~ 2 0.6
execute if score #t bz.state matches 148 run execute as @a at @s run playsound minecraft:entity.generic.explode hostile @s ~ ~ ~ 2 0.5
execute if score #t bz.state matches 10 run tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"no... NO...","color":"dark_purple"}]
execute if score #t bz.state matches 48 run tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"I KEPT HIM. I KEPT EVERY ONE OF THEM.","color":"dark_purple"}]
execute if score #t bz.state matches 96 run tellraw @a ["",{"text":"<eli> ","color":"dark_gray"},{"text":"i remember my name.","color":"light_purple"}]
execute if score #t bz.state matches 118 run tellraw @a ["",{"text":"<The Hollow Grin> ","color":"dark_gray"},{"text":"YOU WILL FORGET ME","color":"dark_purple","obfuscated":true}]
execute if score #t bz.state matches 145 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] at @s run function nameless:grin/burst
execute if score #t bz.state matches 146 run execute as @e[type=armor_stand,tag=bz.rb,tag=bz.grin,limit=1] at @s run function nameless:rig/remove
execute if score #t bz.state matches 149 run function nameless:grin/scatter
execute if score #t bz.state matches 182 run kill @e[type=block_display,tag=bz.frag]
execute if score #t bz.state matches 190 run scoreboard players set #pending bz.var 2
execute if score #t bz.state matches 190 run nameless fx @a meltdown 260
execute if score #t bz.state matches 230 run tellraw @a {"text":"java.lang.NullPointerException: \"grin\" is null","color":"red"}
execute if score #t bz.state matches 300 run tellraw @a ["",{"text":"Saving world... ","color":"gray"},{"text":"forgetting","color":"red","obfuscated":true}]
execute if score #t bz.state matches 380 run tellraw @a {"text":"Internal Exception: the world has ended","color":"red"}
execute if score #t bz.state matches 900.. run function nameless:end/do_reset
